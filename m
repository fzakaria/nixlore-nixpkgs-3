From: "winniequinn" <winniequinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iosevka: 1.4.2 -> 1.11.4
Date: Sat, 18 Mar 2017 19:39:29 +0000
Message-ID: <24019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24019
X-GitHub-Login: winniequinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan

###### Motivation for this change

1.11.4 contains numerous improvements including ligatures and fixes to font weights.

###### Things done

I switched "default.nix" from using `fetchFromGitHub` to simply pulling down the release as a zip via `fetchurl`. This seems like the best approach given that the repositoriy no longer contains font files and the alternative would be to build them from scratch.

This is my first time submitting a PR to nixpkgs, so please bonk me if I made any mistakes!

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24019
base-commit: 7960739f8616f5eb708de7c0badc714af3b08147
