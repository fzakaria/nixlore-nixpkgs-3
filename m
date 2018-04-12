From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] steamcmd: init at 20180104
Date: Thu, 12 Apr 2018 22:42:43 +0000
Message-ID: <38878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38878
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Package the `steamcmd` utility for NixOS.

Curiously, `steamcmd.sh` and its libraries *must* reside in a Steam root such that it can overwrite itself at runtime. So I've adapted the [debian wrapper](https://anonscm.debian.org/cgit/pkg-games/steamcmd.git/tree/debian/scripts/steamcmd) which basically copies the system install over to the user's Steam root if it doesn't exist.

An interesting possibility could be to use this tool to install Steam games to the Nix store. It would be of limited use for packaging, however, because Steam games aren't versioned.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38878
base-commit: 113f4d7b445e90b17a636584bbda40155baa3409
