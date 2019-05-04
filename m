From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ffsend: 0.2.45 -> 0.2.46
Date: Sat, 04 May 2019 22:13:17 +0000
Message-ID: <60945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60945
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/timvisee/ffsend/releases/tag/v0.2.46

Extend the xclip/xsel support to all BSD variants and add BSD to the supported platforms list.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

A change in this version tweaks clipboard support for all BSD variants, so I figured it was safe to declare that this supported all BSD variants. It seems there's no pre-built `lib.platforms` entry for BSD, just for specific BSD flavors, which is why I ended up using `[ stdenv.lib.systems.inspect.patterns.isBSD ]`. I wasn't sure if there's a better way to do this. I'm also wondering if I should just give up and use `platforms.unix`, except I don't know if `ffsend` works on Cygwin (which is part of `platforms.unix`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60945
base-commit: 2581d95be83a73f598254879948c2d89f3252c53
