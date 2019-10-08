From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] seg3d: remove
Date: Tue, 08 Oct 2019 18:34:16 +0000
Message-ID: <70774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70774
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
* seg3d was packaged in 2009, but the packaged version has never been updated since and the package is marked broken for 2.5 years (see https://github.com/NixOS/nixpkgs/commits/d27643bc0ae06ed52a5d88aa875d79d1da9ffcb1/pkgs/applications/graphics/seg3d/default.nix) 
* seg3d itself seems to be under quite active development (see: https://github.com/SCIInstitute/Seg3D ). To me it makes sense to throw the old packaging file away and start a fresh approach if someone wants to have it back (which haven't been the case in years) than keeping the old broken file forever for "just in case".

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70774
base-commit: 488e6b7a239812bf5243acf7a3f3f0054229aeab
