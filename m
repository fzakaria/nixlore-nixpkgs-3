From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 17.03's nixStable can't be used to build 17.03
Date: Thu, 15 Jun 2017 14:35:02 +0000
Message-ID: <26600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26600
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Looks like the latest Nix (1.11.10) has security improvements that limit various permissions/ownership actions during a build.

While some of these have been fixed (https://github.com/NixOS/nixpkgs-channels/commit/ad413fdb584736e7db1dc7a17bd6d5384de95904), many remain.

Being able to build packages from source, instead of using the binary cache, is a pretty important requirement for the release channel!

Examples (incomplete list, only one of my builders is using the latest "nix"):

* [x] at
* [x] cron
* [x] logcheck
* [x] logkeys
* [x] udevil
* [x] uucp
* [x] super
* [x] xconq

### Steps to reproduce

* `nix-build '<nixos>' -A at --check`
* error:
```
install flags: install SHELL=/nix/store/fi3mbd2ml4pbgzyasrlnp0wyy6qi48fh-bash-4.4-p5/bin/bash    
/nix/store/k8dyhz9hrjydl23ny3131am6cws1rc07-coreutils-8.26/bin/install -c -m 755 -d /nix/store/2s9vbmdr7h5mmw5yqf6s78mva0n8mx60-at-3.1.16/bin
/nix/store/k8dyhz9hrjydl23ny3131am6cws1rc07-coreutils-8.26/bin/install -c -m 755 -d /nix/store/2s9vbmdr7h5mmw5yqf6s78mva0n8mx60-at-3.1.16/sbin
/nix/store/k8dyhz9hrjydl23ny3131am6cws1rc07-coreutils-8.26/bin/install -c -m 755 -d /nix/store/2s9vbmdr7h5mmw5yqf6s78mva0n8mx60-at-3.1.16/doc
/nix/store/k8dyhz9hrjydl23ny3131am6cws1rc07-coreutils-8.26/bin/install -c -m 755 -d /nix/store/2s9vbmdr7h5mmw5yqf6s78mva0n8mx60-at-3.1.16/doc/at
/nix/store/k8dyhz9hrjydl23ny3131am6cws1rc07-coreutils-8.26/bin/install -c -m 6755 -s at /nix/store/2s9vbmdr7h5mmw5yqf6s78mva0n8mx60-at-3.1.16/bin
/nix/store/k8dyhz9hrjydl23ny3131am6cws1rc07-coreutils-8.26/bin/install: cannot change permissions of '/nix/store/2s9vbmdr7h5mmw5yqf6s78mva0n8mx60-at-3.1.16/bin/at': Operation not permitted
make: *** [Makefile:98: install] Error 1
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
**`17.03.1316.412b0a17aa (Gorilla)`**
* Nix version: (run `nix-env --version`)
**`nix-env (Nix) 1.11.10`**
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
**`17.03.1316.412b0a17aa`**
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
**`build-use-sandbox = true`**

## Solutions

* Address the failing packages, as has been done already with openssl and others.
* Revert the Nix version bump (if these issues can't be resolved in a timely fashion, but I'm optimistic)
* Throw Hydra-powered builder goodness at rebuilding the channel from scratch
  * Possibly automate this when a Nix version change is introduced (?)

-----------------------------------------

List:

* [x] coreutils
* [x] [ddccontrol](https://hydra.nixos.org/build/54539760/nixlog/1)
* [x] firejail
* [x] irods
* [x] leafnode
* [x] libcgroup
* [x] libutemper
* [x] kbdlight
* [x] mailman
* [x] mailutils
* [x] mcron
* [x] mtr
* [x] netselect
* [x] [qtsvg](https://hydra.nixos.org/build/54540217/nixlog/1)
* [x] slock
* [x] thttpd
* [x] wcslib

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26600
