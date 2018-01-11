From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stumpwm: Work around dependency load errors during build
Date: Thu, 11 Jan 2018 08:27:44 +0000
Message-ID: <33734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33734
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The stumpwm package has been broken since late 2017. My guess is that this was caused by https://github.com/NixOS/nixpkgs/pull/28810 but it's a bit hard to pinpoint exactly.

Note that this patch is merely a work-around. Something seems to be wrong with how the stumpwm system's dependency are loaded. As you can see, I worked around this by loading them explicitly before the build. @bradleyjensen since you recently overhauled the quicklisp-to-nix / lisp-packages code, maybe you have an idea of how to properly address this?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33734
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
