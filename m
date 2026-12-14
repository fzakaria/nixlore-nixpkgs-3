From: "NullString1" <NullString1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plasticity: fix startup crash on 26.2.x
Date: Mon, 14 Dec 2026 12:20:26 +0000
Message-ID: <602300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602300
X-GitHub-Login: NullString1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214122026.jL0JOI1dm_S8GuqIWW-HW6uoQzGs6C1RweOnexX9toU@z>

Fixes two startup issues in `plasticity` 26.2.x:

1. **Renderer crash (`Render process gone { reason: 'crashed', exitCode: 139 }`):**
   `lib/Plasticity/resources/app.asar.unpacked/.webpack/renderer/pk.node` appears to verify its own on-disk integrity at startup (it `mmap`s the entire file read-only and immediately faults with `SIGSEGV` if modified). Running `autoPatchelfHook` over it modifies its ELF headers (appending a `LOAD` segment for `.dynsym`/`.dynstr`), triggering the crash.
   - Disable automatic `autoPatchelf` (`dontAutoPatchelf = true`) and stripping (`dontStrip = true`), temporarily move `pk.node` aside while running `autoPatchelf -- "$out"` in `postFixup`, and supply its runtime library paths (`stdenv.cc.cc` lib + the `renderer` directory) via `LD_LIBRARY_PATH` in `gappsWrapperArgs`.

2. **GPU process EGL error (`Could not dlopen native EGL: libEGL.so.1`):**
   `libGLESv2.so` (ANGLE) fails to `dlopen("libEGL.so.1")` because `DT_RUNPATH` on the main `Plasticity` binary is not transitive to `dlopen()` calls from shared libraries.
   - Include `libglvnd` in the `LD_LIBRARY_PATH` wrapper prefix.


Issue and fix diagnosed with assistance from Gemini Neon, all changes were hand reviewed and tested afterwards.

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/602300
base-commit: ee9d51d434db05015d2333fff7bfbae0eeea2926
