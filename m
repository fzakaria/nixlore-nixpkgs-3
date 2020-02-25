From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libyamlcpp: don't use multiple outputs
Date: Tue, 25 Feb 2020 02:58:09 +0000
Message-ID: <81004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81004
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This package uses CMake's `install(EXPORT ...)` command which assumes that libraries can be found relative to the CMake files. This results in the following error when this package is imported by another CMake package:
```
CMake Error at /nix/store/n77s62wwd9m7cjqd4hky91h2khkiy06n-libyaml-cpp-0.6.3-dev/lib/cmake/yaml-cpp/yaml-cpp-targets.cmake:74 (message):
  The imported target "yaml-cpp" references the file

     "/nix/store/n77s62wwd9m7cjqd4hky91h2khkiy06n-libyaml-cpp-0.6.3-dev/lib/libyaml-cpp.so.0.6.3"

  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     "/nix/store/n77s62wwd9m7cjqd4hky91h2khkiy06n-libyaml-cpp-0.6.3-dev/lib/cmake/yaml-cpp/yaml-cpp-targets.cmake"

  but not all the files it references.

Call Stack (most recent call first):
  /nix/store/n77s62wwd9m7cjqd4hky91h2khkiy06n-libyaml-cpp-0.6.3-dev/lib/cmake/yaml-cpp/yaml-cpp-config.cmake:11 (include)
  src/rviz/CMakeLists.txt:1 (find_package)
```
Disabling multiple outputs only results in a small increase in closure size (936K -> 1.1M).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @andir

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81004
base-commit: a760b217c8bd5e46f41e21a555582e51ba26e151
