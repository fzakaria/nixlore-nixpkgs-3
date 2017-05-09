From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Make zshrc more predictable
Date: Tue, 09 May 2017 16:12:20 +0000
Message-ID: <25648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25648
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make zshrc more predictable by modifying the initialization scripts.

###### Motivation for this change

Originally, `programs.zsh` sets default values for some initialization scripts.
Nix resolves the case of multiple values by concatenating them all.
It is however impossible to predict where the default script will be inserted; but we never want the default value to override the user-specified ones.

I encountered the problem when trying to augment nix-shell with zsh-specific hooks. As the hooks were inserted at unpredictable points in the scripts, it would sometimes fail.

###### Things done

Now, it doesn't set default values; almost everything is hardcoded at the beginning of the initialization file. Apart from predictability, it doesn't change anything.

Note that the point at which the `promptInit` script is evaluated has changed. For reasons I didn't investigate it seems to want to be evaluated last.

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25648
base-commit: 968e0b2bafd724e6cfeff1584bcf99d1d2941d66
