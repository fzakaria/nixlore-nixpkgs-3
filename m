From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] partitionmanager,kpmcore: 3.3.{0,1} -> 4.1.0
Date: Tue, 07 May 2019 06:15:47 +0000
Message-ID: <61077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61077
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

https://stikonas.eu/wordpress/2019/05/02/kde-partition-manager-4-0/

I've had some trouble with the permissions/auth situation,
even running it as root doesn't seem to work?

This may be my environment, but should hold off merging until
someone reports the updated versions are working for them
or I sort out what's going on locally :).

---

2020:

* bump further to 4.1.0
* no longer need to pin to "newer" utillinux, version in-tree is sufficient (newer than the pin anyway)
* Drop `wrapQtAppsHook` since qt's `mkDerivation` is already used
  (not sure the use of both `wrapGAppsHook` and qt wrapper hook will work properly as-is but double-including seems unhelpful regardless)

Still issues running w/o sudo, not sure what that's about.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61077
base-commit: 3749a8c10e5704457daa690b0e8cae256a8e3729
