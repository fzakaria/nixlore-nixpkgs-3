From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bash-completion: call readlink without errors on Darwin
Date: Fri, 10 Feb 2017 20:58:53 +0000
Message-ID: <22639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22639
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I use nix on a mac.  When I tried to source the completions, I get a blizzard of errors about invoking readlink with the `-f` option.  Presumably this breaks some completions, though the error messages themselves are worth fixing.  I assume they hasn't been reported in the past because you have to go a bit out of your way to use the package outside of nixos.

I don't pretend to fully get what readlink is doing here; I just stole the solution from the matching homebrew package.

###### Things done

- Built on platform(s)
   - [x] macOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22639
base-commit: 442b4d65c3b0dac5a81816f6d4713996065af735
