From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] SDL_mixer: enable MikMod
Date: Sat, 22 Feb 2020 18:35:20 +0000
Message-ID: <80817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80817
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[pingus](https://github.com/NixOS/nixpkgs/tree/46420bbaa3f8f79ce7b9ee68e98eba1f7bce2db6/pkgs/games/pingus) fails to play music without MikMod support from [SDL_mixer](https://github.com/NixOS/nixpkgs/tree/46420bbaa3f8f79ce7b9ee68e98eba1f7bce2db6/pkgs/development/libraries/SDL_mixer).

With this change pingus plays music.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
    (no executable files)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
    ~8 KiB increase
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80817
base-commit: c2c5dcc00b05f0f6007d7a997dc9d90aefb49f28
