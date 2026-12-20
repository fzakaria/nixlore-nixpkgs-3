From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flutter-secure-storage-linux: remove libsecret libgcrypt propagation
Date: Sun, 20 Dec 2026 18:47:26 +0000
Message-ID: <605162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605162
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not needed anymore with the switch of libsecret to gnutls. https://github.com/NixOS/nixpkgs/pull/563817
I checked it by running the following:
```
❯ pcat /nix/store/8kaignrdyyapdq677s7wh7pq32qqifb5-libsecret-0.21.8.2-dev/lib/pkgconfig/libsecret-1.pc
prefix=/nix/store/fd3vmv0y5rizw82kk97bamnszdxwxmld-libsecret-0.21.8.2
includedir=/nix/store/8kaignrdyyapdq677s7wh7pq32qqifb5-libsecret-0.21.8.2-dev/include
libdir=${prefix}/lib

exec_prefix=${prefix}
datarootdir=${prefix}/share
datadir=${datarootdir}
sysconfdir=${prefix}/etc

Name: libsecret-1
Description: GObject bindings for Secret Service API
Version: 0.21.8.2
Requires: glib-2.0 >= 2.44, gio-2.0 >= 2.44, gio-unix-2.0 >= 2.44
Requires.private: gnutls >= 3.8.2
Libs: -L${libdir} -lsecret-1
Cflags: -I${includedir}/libsecret-1
```
And:
```
❯ grep -R -nE 'gnutls|gcrypt' \
  /nix/store/8kaignrdyyapdq677s7wh7pq32qqifb5-libsecret-0.21.8.2-dev/include
```
Which returned nothing.

REF: https://github.com/NixOS/nixpkgs/issues/573961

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
GitHub: https://github.com/NixOS/nixpkgs/pull/605162
base-commit: b87fffca28fef043178c5905473482f72c08f152
