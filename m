From: "cadm-frank" <cadm-frank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: taskwarrior fails to sync with gnutls update to 3.5.13
Date: Tue, 13 Jun 2017 12:24:42 +0000
Message-ID: <26549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26549
X-GitHub-Login: cadm-frank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

taskwarrior fails to sync with gnutls update to 3.5.13

### Steps to reproduce

$ /nix/store/34m4dzb9r858xvzblxk5j2zggshyr6v1-taskwarrior-2.5.1/bin/task sync
Syncing with 1.2.3.4:53589

Sync successful.  2 changes uploaded.

$ nix-store -qR /nix/store/34m4dzb9r858xvzblxk5j2zggshyr6v1-taskwarrior-2.5.1/bin/task | sed -e 's_^[^-]*-__' | sort | fgrep gnutls
gnutls-3.5.10

$ /nix/store/4z7nagmkilhnb21k46fcm24nii13bgwd-taskwarrior-2.5.1/bin/task sync
Syncing with 1.2.3.4:53589

Handshake failed.  Error in the certificate.
Sync failed.  Could not connect to the Taskserver.

$ nix-store -qR /nix/store/4z7nagmkilhnb21k46fcm24nii13bgwd-taskwarrior-2.5.1/bin/task | sed -e 's_^[^-]*-__' | sort | fgrep gnutls
gnutls-3.5.13

Only gnutls seems to have been updated if going by the version numbers.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
17.03.1298.5bafc71b61 (Gorilla)
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.9
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"17.03.1298.5bafc71b61"
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26549
