From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] frozen-bubble: init at 2.212
Date: Wed, 23 Oct 2019 13:29:03 +0000
Message-ID: <71814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71814
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Patched `sdl-config --libs` to return the library path of all SDL-like packages, the same way it does with `sdl-config --cflags` right now. (the alternative to this would be to patch `ExtUtils::CBuilder` to understand that `NIX_LDFLAGS` exists, which should also be done at some point)
- `SDL_Pango` has been fixed with a Debian patch, and a second custom patch.
- `Alien::SDL` has been patched to skip trying to download sources from a now-defunct website, and to skip a broken test
- `frozen-bubble` has had `-Wall -Werror` removed, and proper linkage for SDL_mixer (necessary to avoid include header errors)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @lovek323 (for the SDL change)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71814
base-commit: 6445a7cf7d471e8629011b53d8a4a6999e68f7cc
