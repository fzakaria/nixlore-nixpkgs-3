From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: set LD_LIBRARY_PATH in shellHook
Date: Mon, 01 May 2017 16:53:36 +0000
Message-ID: <25398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25398
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
When we load a haskell package environment with `nix-shell` and load ghci with `cabal repl`, system libraries that are properly declared in an `extra-libraries` stanza in the .cabal file aren't found even if `ghc` finds the libraries during compilation (or rather linking). A workaround is to add the library paths with an `extra-lib-dirs` stanza manually per project. My guess is that proper compilation is done with the system linker which knows about `NIX_LDFLAGS` and `ghci` does something else and is (understandably) unaware of `NIX_LDFLAGS`. I found that it respects `LD_LIBRARY_PATH` though, so I just copy the paths from `NIX_LDFLAGS` to `LD_LIBRARY_PATH` within the `shellHook`.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25398
base-commit: 5e5d16f425397fd7cb1b42256a0dc25e76e1b4bc
