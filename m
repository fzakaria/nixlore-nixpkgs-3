From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox 52.0 FTBFS (NSS < 3.28.3)
Date: Mon, 13 Mar 2017 13:54:47 +0000
Message-ID: <23843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23843
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Firefox fails to build from source. Current version of NSS in nixpkgs is 3.28.1, but firefox needs 3.28.3.
```
DEBUG: configure:10605: checking for nss-config
DEBUG: configure:10640: checking for NSS - version >= 3.28.3
DEBUG: configure: error: you don't have NSS installed or your version is too old
ERROR: old-configure failed
builder for ‘/nix/store/p68zgmj2bqsjbd93lkcmm78kgwsiw3n7-firefox-unwrapped-52.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/bm6xm1cjpr5f4fm87hifa91ahngfp3fg-firefox-52.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/bm6xm1cjpr5f4fm87hifa91ahngfp3fg-firefox-52.0.drv’ failed
```
### Steps to reproduce

    $ nix-build  -A firefox '<nixpkgs>'

## Technical details

 * Ubuntu 16.04.2 LTS xenial
 * nix-env (Nix) 1.11.7
 * Nixpkgs 17.09pre102933.26625c9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23843
