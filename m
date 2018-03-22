From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] freetype: fix freetype-config
Date: Thu, 22 Mar 2018 22:53:54 +0000
Message-ID: <37669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37669
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`freetype-config` executable appears to be non-functional in staging after freetype update. This may be causing build failures as seen here - https://hydra.nixos.org/build/71674994/nixlog/1.

Note that I'm way out of my comfort zone here so the "fix" may very well be wrong. But at the very least `freetype-config` no longer exits with cryptic errors and `SDL_ttf` builds.

Also - `freetype-config` is going to be deprecated - http://git.savannah.gnu.org/cgit/freetype/freetype2.git/commit/?id=b0a93839b52818abbfe9b4c8755b4aa0f5232063 - so it might be worth chasing down individual build failures and trying to convince them to use `pkg-config` instead (`SDL_ttf` seem to be happy with that).

/cc @abbradar @ttuegel

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37669
base-commit: 91072b7b23eae18c7be986d44f47c6e3dfe4ce92
