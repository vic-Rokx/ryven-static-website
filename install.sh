#!/bin/sh
# ryven's installer, at a shorter address:
#
#   curl -fsSL https://ryven.kyber.run/install.sh | sh
#
# It fetches the one in ryven's repository and runs it, with the same
# environment (RYVEN_VERSION, RYVEN_INSTALL_DIR, ...), so there is one
# installer, there:
# https://github.com/vic-Rokx/ryven/blob/main/install.sh
set -eu
script=$(curl -fsSL https://raw.githubusercontent.com/vic-Rokx/ryven/main/install.sh) ||
    { printf 'error: could not fetch the installer from github.com\n' >&2; exit 1; }
sh -c "$script"
