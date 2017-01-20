From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Fix OpenCL support
Date: Fri, 20 Jan 2017 00:41:10 +0000
Message-ID: <21995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21995
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This makes OpenCL work properly on NixOS. `ocl-icd` now searches for .icd vendor files in `/run/opengl-drivers{,32}/etc/OpenCL/vendors`. This means that you can add OpenCL drivers to `hardware.opengl.extraPackages{,32}` and have them available.

Also moved Nvidia .icd file to the right place.

This was tested with Beignet and `opencl-info` (both architectures); seem to work fine.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @kierdavis

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21995
base-commit: 35aebd45f236127a6d33ee07e13082b9876b9813
