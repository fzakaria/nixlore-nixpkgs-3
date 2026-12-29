From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnutls: remove nettle propagation
Date: Tue, 29 Dec 2026 17:07:00 +0000
Message-ID: <609016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609016
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229170700.gZQUyw1y03pWkiV7lrh1Fy11cbUPyXjZ6yUkWs7DqT0@z>

It came to my attention that nettle is propagated  in gnutls in here: https://github.com/NixOS/nixpkgs/pull/608860

This seems wrong, there is no reason for it.
I grep-ed the headers and found no reference:
```
grep -RniE 'nettle' ./result-dev/include/
```
And the pkg-config metadata shows it as private:
```
cat result-dev/lib/pkgconfig/gnutls.pc 
# Process this file with autoconf to produce a pkg-config metadata file.

# Copyright (C) 2004-2012 Free Software Foundation, Inc.

# Copying and distribution of this file, with or without modification,
# are permitted in any medium without royalty provided the copyright
# notice and this notice are preserved.  This file is offered as-is,
# without any warranty.

# Author: Simon Josefsson

prefix=/nix/store/qi2xa8r4n51y5aakgbdk7jakvnpb6m9n-gnutls-3.8.14
exec_prefix=${prefix}
libdir=/nix/store/qi2xa8r4n51y5aakgbdk7jakvnpb6m9n-gnutls-3.8.14/lib
includedir=/nix/store/rgfd5pc8ab6d0if6nvc3nvyl9w7c85ac-gnutls-3.8.14-dev/include

Name: GnuTLS
Description: Transport Security Layer implementation for the GNU system
URL: https://www.gnutls.org/
Version: 3.8.14
Libs: -L${libdir} -lgnutls
Libs.private:       -L/nix/store/9b5vvls9g8dp6b08gi1il7pwcwrzl5xi-gmp-with-cxx-6.3.0/lib -lgmp -lunistring  
Requires.private: nettle, hogweed, libtasn1, libidn2, p11-kit-1, zlib, leancrypto
Cflags: -I${includedir}
```
## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609016
base-commit: 5be764cc3b482d1c9d4b8bf2a7a3243e9ddf1834
