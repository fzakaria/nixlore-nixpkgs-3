From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/36] [18.09] mate updates and downgrades
Date: Mon, 21 Jan 2019 08:31:56 +0000
Message-ID: <54410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54410
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Backport of #53944 as agreed by @lheckemann and @Mic92

Should be good, though there's is one important point raised by @lheckemann
> Does user config remain compatible if you run 1.21? If it does some sort of schema upgrades that make a downgrade impossible that would be a pain…

###### Notes

I think two of the commits had to be turned into upgrades off of the stable release, additionally I've made sure that we're not using the renamed `gobject-introspection` in 18.09 accidentally.

###### Things done

I've built a vm with mate off of current 18.09 did some stuff then built it again with this current branch and did some stuff. Didn't see any apparent issues.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54410
base-commit: 50f41ea2fcf86def32799f75577a4fe5cfd1132e
