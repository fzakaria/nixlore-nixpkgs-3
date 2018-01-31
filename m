From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] [WIP] Proof of concept: Provide default libGL aliases
Date: Wed, 31 Jan 2018 15:56:14 +0000
Message-ID: <34461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34461
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Alternative attempt to resolve libGL hell, via smooth transition to libglvnd
(this is first step, where no hashes shoudl be changes (or at least minimise rebuild as possible).

(second commit to chromium/default.nix) marked as `treewide` is just placeholder, I plan to have 3 commits replacing mesa-* with libGL* everywhere.

So next step will provide function to make derivation for `/run/opengl-drivers`, something, which can be useed as:
```
mkOpenglDriversSet {
    libGL_provider = mesa_drivers;
    libGLvnd_drivers = [];
    vulcan_drivers = [];
    opencl_drivers = [];
}
```
or
```
mkOpenglDriverSet {
    libGL_provider = libglvnd;
    libGLvnd_drivers = [ mesa_drivers_glvnd nvidia_drivers ...];
    vulcan_drivers = [ some_package_providing_icd_file ];
    opencl_drivers = [ some_package_providing_icd_file ];
}
```
At some moment, we can swtich default `libGL` alias (introduced in first commit) to libglvnd, and it will be single mass-rebuild.  Folks, who have runtime issues with libglvnd, can use first of examples above to use old-style `libGL.so.`

@vcunat @gnidorah  Any thoughts?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34461
base-commit: cdd1b8bc02a7913028cb72949c0bb2ffaf2a35a2
