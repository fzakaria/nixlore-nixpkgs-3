From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gdc: init at 9.3.0
Date: Fri, 20 Sep 2019 10:22:52 +0000
Message-ID: <69144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69144
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As of version 9, GCC has a front-end for the [D language](https://dlang.org/), but the option to do so has not yet been included in nixpkgs. Packaging has been requested before and this is an attempt to move forward #68419 .

However, in the current state it doesn't work quite yet, so I would appreciate any help (I will also ask for help on the [Dlang GDC forum](https://forum.dlang.org/group/gdc)).

Inspiration for the flags that are set has been found in https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=gdc-git .

Issues I ran into when building with `nix-build -p gdc -K --cores 1`:
* When compiling without forcing `--disable-shared`, there are linker errors about needing to compile with `-fPIC`. It seems that some files are built using that flag, but not all, and I'm not sure how to go about forcing it for the rest.
* When invoking `nix-build` without specifying `--cores 1` there are problems when building `libphobos`; it looks like object files are moved before they are generated. This problem goes away when I build on a single core, but of course everything takes a very long time to try out.
* I have disabled bootstrapping for now to speed up the debugging process, hopefully it can be enabled again later on.
* In the current state of commit, when building with a single core, the process gets almost to the end but fails at the last part with
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vgds3ba2r2s8fhqshqc6p0rc555fl8ns-gdc-wrapper-9.2.0
patching script interpreter paths in /nix/store/vgds3ba2r2s8fhqshqc6p0rc555fl8ns-gdc-wrapper-9.2.0
checking for references to /build/ in /nix/store/vgds3ba2r2s8fhqshqc6p0rc555fl8ns-gdc-wrapper-9.2.0...
building '/nix/store/7156ndb6f7a3jca8izbapdsmpd2v7llv-shell.drv'...
builder for '/nix/store/7156ndb6f7a3jca8izbapdsmpd2v7llv-shell.drv' failed to produce output path '/nix/store/rglh1pai765h6x1gjrrk4pbzq8vh1y09-shell'
note: keeping build directory '/tmp/nix-build-shell.drv-1'
error: build of '/nix/store/7156ndb6f7a3jca8izbapdsmpd2v7llv-shell.drv' failed
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @synthetica

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69144
base-commit: 61335d51ace64fa75daa14c58768945af255d997
