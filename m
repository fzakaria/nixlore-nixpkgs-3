From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installer tests fail with random errors
Date: Mon, 20 Feb 2017 16:31:55 +0000
Message-ID: <23020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23020
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Current master [passes](http://hydra.nixos.org/build/49061670) installer test on Hydra but for me on two different physical machines with different configurations build fails. There's more, they fail with random errors, different each time.

Examples:
```
machine# error: anonymous function at /tmp/root/nix/store/8ikvwg07ly32jhwx9fnhknz3xrqgvmdf-nixos-17.03.git.183eeb3/nixos/pkgs/development/libraries/libsndfile/default.nix:1:1 called with unexpected argument ‘Carbon’, at /tmp/root/nix/store/8ikvwg07ly32jhwx9fnhknz3xrqgvmdf-nixos-17.03.git.183eeb3/nixos/lib/customisation.nix:56:12
machine# (use ‘--show-trace’ to show detailed location information)
```
```
machine# missing /nix/store/kmbrk8ggg9lxyrq06s7by9iigw0m4zr1-systemd-232/example/systemd/user/basic.target
machine# builder for ‘/nix/store/2l4j5awx03ll0kn5mjv9ijxi9dgdsyng-user-units.drv’ failed with exit code 1
machine# cannot build derivation ‘/nix/store/alivhi6kns4ks9rddcns2887pd9h7m93-etc.drv’: 1 dependencies couldn't be built
machine# building path(s) ‘/nix/store/ldgzhmmpvkgrq7wv5w5yywcwi433xhjb-users-groups.json’
machine# cannot build derivation ‘/nix/store/89cpcsf0gszg3k074a5qabib3z5xkrd5-nixos-system-nixos-17.03.git.183eeb3.drv’: 1 dependencies couldn't be built
machine# error: build of ‘/nix/store/89cpcsf0gszg3k074a5qabib3z5xkrd5-nixos-system-nixos-17.03.git.183eeb3.drv’ failed
```
```
machine# /nix/store/f4x7al7cj75qpq2fralpx2zpcw66bvjx-nix-1.11.6/bin/nix-store: error while loading shared libraries: liblzma.so.5: cannot open shared object file: No such file or directory
machine: exit status 127
```
```
machine# copy-from-other-stores.pl: error: path ‘/nix/store/yrsknywymm8w3cm94k2x1gc050mbk6j9-systemd-232-dev’ is not valid
machine# copy-from-other-stores.pl: error: path ‘/nix/store/7x3rvfr5267knix95ny0nvp1sm0w9qqa-libusb-1.0.20-dev’ is not valid
machine# copy-from-other-stores.pl: error: path ‘/nix/store/3w715phcnk0prpfqbzawn1g1s6rwxkvk-libxml2-2.9.4-dev’ is not valid
machine# copy-from-other-stores.pl: error: path ‘/nix/store/fai84p66ck5md3kbf8hqwkx0rggssha3-libxslt-1.1.29-dev’ is not valid
machine# copy-from-other-stores.pl: error: path ‘/nix/store/arlnb1fiywskba1xrdf8n4rmnqadkv1x-zlib-1.2.11-dev’ is not valid
machine# building path(s) ‘/nix/store/w3y63q62a4y99m9j51zx05acspw1wxkq-pkg-config-0.29.tar.gz’
machine# copy-from-other-stores.pl: error: path ‘/nix/store/fbcb8723p24y871cdfla0y9jli4spaxx-hook’ is not valid
machine# copy-from-other-stores.pl: error: path ‘/nix/store/vp9x3smmg0wxgsqj3zlhb1nspggjfxdc-libtool-2.4.6-lib’ is not valid
machine# copy-from-other-stores.pl: error: path ‘/nix/store/mq1310msj618b4dws4s23z6mmx80y521-cyrus-sasl-2.5.10’ is not valid


machine# downloading ‘https://pkgconfig.freedesktop.org/releases/pkg-config-0.29.tar.gz’... 
machine# error: unable to download ‘https://pkgconfig.freedesktop.org/releases/pkg-config-0.29.tar.gz’: Couldn't resolve host name (6)
machine# builder for ‘/nix/store/bnyvm9fdz4178i26j37yd081nrn12mnp-pkg-config-0.29.tar.gz.drv’ failed with exit code 1
```
Related: https://github.com/NixOS/nixpkgs/pull/18689 -- both me and @domenkozar experienced this a long time ago.

### Steps to reproduce

1. `nix-build -A tests.installer.simple.x86_64-linux nixos/release.nix`

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) a9584c9510771f96594b4461e9ea546a75bf59d4
* Nix version: (run `nix-env --version`) 1.11.6
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) 183eeb3c0fdac8de3146aedaa6028b474f96db6f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23020
