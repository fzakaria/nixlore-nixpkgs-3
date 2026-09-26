From: "LCS-Dev-Ergos" <LCS-Dev-Ergos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvmPackages_23.lldb: fix build on darwin
Date: Sat, 26 Sep 2026 00:15:37 +0000
Message-ID: <567008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567008
X-GitHub-Login: LCS-Dev-Ergos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260926001537.6NCcPY014PMbSVS6OgfLHEBSvxjFUffQsU10C77Al8A@z>

`llvmPackages_23.lldb` currently fails on aarch64-darwin, right at the end of the build (https://hydra.nixos.org/build/346619724):

```
FAILED: [code=1] bin/lldb
... xcrun codesign -s - -f .../lldb/build/bin/lldb
error: tool 'codesign' not found
```

LLDB 23 changed `lldb/tools/driver/CMakeLists.txt` so that on Apple platforms the driver is always ad-hoc signed, even when no codesigning identity is configured (`LLVM_CODESIGNING_IDENTITY` falls back to `-`). `llvm_codesign` then runs `xcrun codesign`, which isn't available in the sandbox. LLDB 22 and older don't do this, which is why only 23 (and `llvmPackages_git`) are affected.

The fix adds `darwin.sigtool` to `nativeBuildInputs` and sets `CMAKE_CODESIGN=codesign`, so `llvm_codesign` calls sigtool's `codesign` directly instead of going through `xcrun`. Both changes are limited to Darwin and LLVM >= 23, so nothing else gets rebuilt: I checked that the derivations for `llvmPackages_22.lldb` on aarch64-darwin and `llvmPackages_23.lldb` on x86_64-linux are unchanged.

I found this because I moved my own toolchain to LLVM 23 and LLDB was the only piece without a cached binary. With the change it builds in about six minutes on an M1 Pro, the Lua check in `installCheckPhase` passes, and I debugged a small C++ program built with Clang 23 with it (breakpoints, `frame variable` on `std::vector`/`std::map`/`std::string`, expression evaluation, continue to exit).

I used Claude Code (Claude Opus 5.5) to help track down the cause and prepare this change; I reviewed the diff, the build and the debugging session myself before opening it.

Fixes: #608145

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567008
base-commit: 249a1e21bb8651b95d6ce86b56961b1294ec6dc1
