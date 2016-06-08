From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kde5: fix plasma build
Date: Wed, 08 Jun 2016 20:43:39 +0000
Message-ID: <16077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16077
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

http://hydra.nixos.org/build/36743787/log/raw

CMake Error at /nix/store/0l3swqskvpqndhcz22qp45x61d34fsxr-cmake-3.4.3/share/cmake-3.4/Modules/CMakeFindDependencyMacro.cmake:65 (find_package):
  By not providing "FindKF5SysGuard.cmake" in CMAKE_MODULE_PATH this project
  has asked CMake to find a package configuration file provided by
  "KF5SysGuard", but CMake did not find one.

  Could not find a package configuration file provided by "KF5SysGuard" with
  any of the following names:

```
KF5SysGuardConfig.cmake
kf5sysguard-config.cmake
```

  Add the installation prefix of "KF5SysGuard" to CMAKE_PREFIX_PATH or set
  "KF5SysGuard_DIR" to a directory containing one of the above files.  If
  "KF5SysGuard" provides a separate development package or SDK, be sure it
  has been installed.
Call Stack (most recent call first):
  /nix/store/ciiwri0pz99kph3qmpsiwhxpxrhxkb1b-plasma-workspace-5.6.4-dev/lib/cmake/LibTaskManager/LibTaskManagerConfig.cmake:71 (find_dependency)
  CMakeLists.txt:54 (find_package)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16077
base-commit: bdb8bafd1fb44b5d07fca8f4f2269ffbdf6df711
