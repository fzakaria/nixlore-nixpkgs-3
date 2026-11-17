From: "shahzadp" <shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vulkan-tools: RPATH XCB/X11/wayland for vkcube dlopen
Date: Tue, 17 Nov 2026 21:54:58 +0000
Message-ID: <589648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589648
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117215458.Mha55ieZxr1ZwpCAqEVCTREDgC7KMdwSILIKErLqVos@z>

Fixes #586660.

`vkcube` dlopens its WSI libraries at runtime without going through DT_NEEDED, so the loader must find them via RUNPATH. On NixOS there is no global fallback path - on systems where no Vulkan ICD pre-loads the WSI libraries (e.g. an X-session llvmpipe/NVIDIA ICD), `dlopen("libxcb.so.1")` fails and the cube crashes before showing a window:

```
Cannot load XCB dynamic library.
Exiting ...
```

Adding `libxcb`, `libx11` and `wayland` (already in `buildInputs`) to the RPATH completes the set consumed by `xlib_loader.h` / `xcb_loader.h` / `wayland_loader.h`. These are guarded by `stdenv.hostPlatform.isLinux` - `wayland` is Linux-only, so adding it unconditionally broke Darwin evaluation (caught by ilkecan); Darwin keeps the original `vulkan-loader`-only runpath.

## Verification

A probe program performing the exact dlopen calls the cube makes (`RTLD_NOW | RTLD_LOCAL`, soname only) was linked with the pre- and post-fix RUNPATHs:

Pre-fix (`vulkan-loader` only):

```
OK:   dlopen(libvulkan.so.1)
FAIL: dlopen(libX11.so.6): libX11.so.6: cannot open shared object file: No such file or directory
FAIL: dlopen(libxcb.so.1): libxcb.so.1: cannot open shared object file: No such file or directory
FAIL: dlopen(libwayland-client.so.0): libwayland-client.so.0: cannot open shared object file: No such file or directory
```

Post-fix (adds X11/xcb/wayland):

```
OK:   dlopen(libvulkan.so.1)
OK:   dlopen(libX11.so.6)
OK:   dlopen(libxcb.so.1)
OK:   dlopen(libwayland-client.so.0)
```

`readelf -d` on `vkcube` before/after confirms the new entries land in RUNPATH, and vkcube still launches and logs its GPU normally on this machine (WSLg).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (vkcube launches; probe program dlopens all four WSI libraries)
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

Assisted-by: OpenCode (Inkling 2 Small Free) — summary drafted with assistance, reviewed by @shahzadp.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589648
base-commit: 97dbf1ab43aface2b29229a129b2b0ba75d963c2
