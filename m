From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qq: fix build by adding nettle_3
Date: Fri, 25 Dec 2026 08:32:21 +0000
Message-ID: <607145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607145
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

`qq` fails to build with `auto-patchelf` after the default `nettle` was switched to 4.0 in #598990.

### Original error
```console
searching for dependencies of /nix/store/khxjryhms5sfsx8lfqpyxh66dsasya86-qq-3.2.35-2026-11-03/opt/QQ/resources/app/avsdk/librtmp.so
    libgnutls.so.30 -> found: /nix/store/hhv67zbj8jf4fdqb8n85in6i3vxsa9sx-gnutls-3.8.14/lib
    libhogweed.so.6 -> not found!
    libnettle.so.8 -> not found!
    libgmp.so.10 -> found: /nix/store/9b5vvls9g8dp6b08gi1il7pwcwrzl5xi-gmp-with-cxx-6.3.0/lib
    libz.so.1 -> found: /nix/store/khxjryhms5sfsx8lfqpyxh66dsasya86-qq-3.2.35-2026-11-03/opt/QQ
setting RPATH to: /nix/store/hhv67zbj8jf4fdqb8n85in6i3vxsa9sx-gnutls-3.8.14/lib:/nix/store/9b5vvls9g8dp6b08gi1il7pwcwrzl5xi-gmp-with-cxx-6.3.0/lib:/nix/store/khxjryhms5sfsx8lfqpyxh66dsasya86-qq-3.2.35-2026-11-03/opt/QQ
...
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libhogweed.so.6 wanted by /nix/store/khxjryhms5sfsx8lfqpyxh66dsasya86-qq-3.2.35-2026-11-03/opt/QQ/resources/app/avsdk/librtmp.so
error: auto-patchelf could not satisfy dependency libnettle.so.8 wanted by /nix/store/khxjryhms5sfsx8lfqpyxh66dsasya86-qq-3.2.35-2026-11-03/opt/QQ/resources/app/avsdk/librtmp.so
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```
### Cause

QQ 3.2.35's bundled `opt/QQ/resources/app/avsdk/librtmp.so` links against nettle 3.x sonames:
```console
$ readelf -d .../opt/QQ/resources/app/avsdk/librtmp.so | grep NEEDED
 0x0000000000000001 (NEEDED) Shared library: [libgnutls.so.30]
 0x0000000000000001 (NEEDED) Shared library: [libhogweed.so.6]
 0x0000000000000001 (NEEDED) Shared library: [libnettle.so.8]
 0x0000000000000001 (NEEDED) Shared library: [libgmp.so.10]
 0x0000000000000001 (NEEDED) Shared library: [libz.so.1]
 0x0000000000000001 (NEEDED) Shared library: [libc.so.6]
```
The `qq` package does not declare `nettle` in `buildInputs`. Previously `autoPatchelfHook` found nettle 3.x transitively through `cups` -> `gnutls` -> `nettle` (it follows RPATHs of libraries in the search path). After #598990 switched the default `nettle` to 4.0, `gnutls` links against `libhogweed.so.7` / `libnettle.so.9`, so the nettle 3.x sonames are no longer available and `auto-patchelf` fails.

### Fix

Add `nettle_3` (3.10.2, which provides `libhogweed.so.6` / `libnettle.so.8`) to `buildInputs`, and declare it in `package.nix` so `callPackage` passes it through to `linux.nix`. `autoPatchelfHook` will then find the libraries and add their path to `librtmp.so`'s RPATH.

`nettle_3` is already available in the binary cache, so this does not require rebuilding nettle. Using `autoPatchelfIgnoreMissingDeps` would not be correct because `librtmp.so` needs these libraries at runtime.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/607145
base-commit: 82a8cdca9e5a0ff1eb4aeef2f82a5f80f6d92e68
