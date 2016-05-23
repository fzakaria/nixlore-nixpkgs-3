From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix qgroundcontrol configure stage
Date: Mon, 23 May 2016 21:24:27 +0000
Message-ID: <15655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15655
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I've been trying to use qgroundcontrol, but couldn't install it due to
an error in the configure stage:

```
~ $ nix-shell --pure -p qgroundcontrol
these derivations will be built:
  /nix/store/ah0hfb91hyg22ls10nnf9k4s0vnwkq7c-qgroundcontrol-2.9.4.drv
building path(s) ‘/nix/store/hqshfrdwpknbgh8cv2rjhw702wk236v0-qgroundcontrol-2.9.4’
qmake: File exists
_makeQtWrapperSetup
unpacking sources
unpacking source archive /nix/store/2rwixfzm7fj3gbqj1rs2c9p965jfxiw4-qgroundcontrol
source root is qgroundcontrol
patching sources
applying patch /nix/store/9jxhwhkw7j2751wwx75g9hjx23hwhmnm-0001-fix-gcc-cmath-namespace-issues.patch
patching file src/Vehicle/Vehicle.cc
patching file src/comm/QGCFlightGearLink.cc
patching file src/comm/QGCJSBSimLink.cc
patching file src/uas/UAS.cc
patching file src/ui/QGCDataPlot2D.cc
configuring
Project ERROR: You must use shadow build.
builder for ‘/nix/store/ah0hfb91hyg22ls10nnf9k4s0vnwkq7c-qgroundcontrol-2.9.4.drv’ failed with exit code 3
error: build of ‘/nix/store/ah0hfb91hyg22ls10nnf9k4s0vnwkq7c-qgroundcontrol-2.9.4.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

This solution probably isn't the best or cleanest, but applying this
patch makes it build successfully for me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15655
base-commit: e0ef352ae76da647d837c3405263c34c11191f8e
