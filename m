From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clang_9: Correct ClangTargets-release.cmake
Date: Sun, 29 Dec 2019 23:41:54 +0000
Message-ID: <76669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76669
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Since commit 4271020 libclang-cpp is also moved to $lib. This adds the missing
substitution in ClangTargets-release.cmake.

I noticed this when building  ccls with clang 9:
```nix
nix-build -E 'with import <nixpkgs>{}; \
   ccls.override { llvmPackages = llvmPackages_9; stdenv = llvmPackages_9.stdenv;}'
```
```
...
CMake Error at /nix/store/jr3gkcg4ky7qvyqd9yn6jijs6621j5ql-clang-9.0.0/lib/cmake/clang/ClangTargets.cmake:579 (message):
  The imported target "clang-cpp" references the file

     "/nix/store/jr3gkcg4ky7qvyqd9yn6jijs6621j5ql-clang-9.0.0/lib/libclang-cpp.so.9"

  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     "/nix/store/jr3gkcg4ky7qvyqd9yn6jijs6621j5ql-clang-9.0.0/lib/cmake/clang/ClangTargets.cmake"

  but not all the files it references.

Call Stack (most recent call first):
  /nix/store/jr3gkcg4ky7qvyqd9yn6jijs6621j5ql-clang-9.0.0/lib/cmake/clang/ClangConfig.cmake:18 (include)
  CMakeLists.txt:71 (find_package)
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Mainly tested with ccls.

###### Notify maintainers

cc @matthewbauer, @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76669
base-commit: 51e91f0e8bb449b9025f6d2b6596c3a94f8d4932
