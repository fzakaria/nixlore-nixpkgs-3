From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake doesn't detect clang features on darwin
Date: Sat, 26 Jan 2019 01:35:43 +0000
Message-ID: <54606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54606
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Some packages fail to compile with following error:
```
-- Configuring done
CMake Error in CMakeLists.txt:
  No known features for CXX compiler

  "Clang"

  version 5.0.2.
```
or, in some cases, build will silently fail to add options like `--std=c++11`. This happens because cmake fails to detect "features" of our clang.

**We already have some workarounds put in:**

https://github.com/NixOS/nixpkgs/blob/9310fc3e1345d35afec56e2ba3261f5f627576c6/pkgs/development/python-modules/pyarrow/default.nix#L22-L23

https://github.com/NixOS/nixpkgs/blob/9310fc3e1345d35afec56e2ba3261f5f627576c6/pkgs/development/libraries/poppler/default.nix#L36-L37

**A more robust technique involves setting CMP0025 to NEW:**

https://github.com/NixOS/nixpkgs/blob/df3142f118e3f3688f6980a458e553cb7eea2ee7/pkgs/development/libraries/poppler/default.nix#L36-L39

https://github.com/NixOS/nixpkgs/blob/9310fc3e1345d35afec56e2ba3261f5f627576c6/pkgs/development/libraries/qca2/default.nix#L26-L28

https://github.com/NixOS/nixpkgs/blob/9310fc3e1345d35afec56e2ba3261f5f627576c6/pkgs/applications/networking/sniffers/wireshark/default.nix#L55-L57

**We are also setting CMP0025 in our setup hook using cmake arguments, but that doesn't always work:**

https://github.com/NixOS/nixpkgs/blob/9310fc3e1345d35afec56e2ba3261f5f627576c6/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L61

The reason why this helps is because cmake has a guard that prevents feature checks from executing whenever CMP0025 is not set to "NEW"
https://github.com/Kitware/CMake/blob/9620cb935a49e7b4955f5b1d0ffa2e93b4327591/Modules/Compiler/Clang-CXX.cmake#L8-L11
The reason for putting this was that those feature checks are version dependant and AppleClang uses a different version scheme. In principle, CMP0025 is about giving an Apple clang an "AppleClang" ID and not just "Clang", but that is not a reason for non-Apple clang "Clang" to miss out on compiler feature detection. This is an upstream bug.

## Possible workarounds

1. A more robust way to propagate CMP0025 setting. This should help builds where it is not set just because we are not the ones calling "cmake". There is also a possibility for buggy CMakeFiles.txt that seemingly works, but manages to ignore CMP0025 setting from the command line.
2. Patch out the guard from cmake. This would help with all of the issue on nixpkgs side, but also detect wrong features if someone tried to use our cmake with the Apple toolchain. On the other hand this would fix builds against non-Apple clang performed outside nixpkgs.

<!--
### Appendix: buggy CMakeFiles.txt
```nix
with import <nixpkgs> {};

stdenv.mkDerivation {
  name = "test";
  srcs = [
    (builtins.toFile "CMakeLists.txt" ''
      project(test)
      cmake_minimum_required(VERSION 3.0) # this should have been the first line
      add_library (hello hello.cxx)
      target_compile_features(hello PRIVATE cxx_constexpr)
    '')
    (builtins.toFile "hello.cxx" ''
      int main(void) { return 0; }
    '')
  ];
  unpackPhase = ''
    for file in $srcs; do
      ln -s "$file" "$(stripHash "$file")"
    done
  '';
  buildInputs = [ cmake ];
  installPhase = ''
    touch "$out"
  '';
}
```
fails on macOS:
```
CMake Error at CMakeLists.txt:4 (target_compile_features):
  target_compile_features no known features for CXX compiler

  "Clang"

  version 5.0.2.


-- Configuring incomplete, errors occurred!
```
-->

### TODO

* [ ] Find/file upstream bug
* [ ] Look for other manifestations of this bug by looking for expressions setting "--std=c++11" and such
* [ ] Fix bug in nixpkgs

### See also

* https://trac.macports.org/ticket/53615#no1
* https://bugreports.qt.io/browse/QTBUG-57886?page=com.atlassian.jira.plugin.system.issuetabpanels%3Acomment-tabpanel&showAll=true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54606
