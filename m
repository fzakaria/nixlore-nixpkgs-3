From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Accept strings with Nix paths as proper shells
Date: Sun, 09 Apr 2017 23:40:01 +0000
Message-ID: <24786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24786
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I have a special user account on a server for the sole purpose of playing NetHack. It's forced (via SSH's `ForceCommand` and `extraUsers.*.shell`) to run special script (`writeScript`) which `exec`s the game, so the only thing one can do after he/she logs in to the account is to play the game. Without this patch you can't use any such custom script as the shell because it detects that it's in Nix store, "reverses" derivation from it and fails to find needed attributes. This makes `shellPackage` to require a derivation and fixes `toShellPath` so that such paths are accepted.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24786
base-commit: fa652cef2211c95467451fb3d3e8617e7fa07264
