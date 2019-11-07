From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/24] mesa: 19.2.1 -> 19.2.3 (and associated fixes)
Date: Thu, 07 Nov 2019 20:38:27 +0000
Message-ID: <72999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72999
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This was released the other day, and I want to use it on my AMD gpu.

A lot of things have changed upstream, `mesa` stopped providing a bunch of headers as `libglvnd` also provides the same headers (though not _exactly_ the same), so we need a bit of fixups for some packages to build.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that Affected packagesrelevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @vcunat

### **List of affected packages**

###### New failures
None

###### Still failing (ie failing since before this PR)
- python38Packages.pysonos
- appeditor
- liquidfun
- ~python27Packages.neurotools~ - Package dropped, thanks @nico202
A dependency is python3 only while neurotools is python2 only
cc maintainer @nico202
- python37Packages.tensorflow
- python37Packages.edward
Pulls in tensorflow

###### Unknown
- qt59.qtwebkit
I don't want to waste time on this package, it's not really used by anything
A follow-up PR removing Qt 5.9 will be created

##### Notes
- libGLU_combined should be removed in a follow-up PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72999
base-commit: f364708ce9cbe3fb67427110da567e6bc6277a6b
