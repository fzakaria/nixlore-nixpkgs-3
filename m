From: "forficate" <forficate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] crashplan: refactor allowing local version bumping with overrideAttrs
Date: Sat, 17 Jun 2017 11:40:39 +0000
Message-ID: <26666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26666
X-GitHub-Login: forficate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It was not possible to increment the version of crashplan locally using overrideAttrs due to the hardcoded version in the installPhase.

Now a user can modify the `src` and `name` values to increment the version manually in their configuration using overrideAttrs.

###### Things done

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

cc @sztupi @domenkozar @jerith666

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26666
base-commit: d88c0cf8678c7accbd95010bb20ea0812a48bac5
