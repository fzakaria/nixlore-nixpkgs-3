From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yarn2nix: successfully build packages with "@" and "/" in their name
Date: Wed, 23 May 2018 20:46:17 +0000
Message-ID: <41001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41001
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

My workplace releases "scoped" node packages, whose names can be things like `@scope/foo`.  It's possible to override the name of the package's derivation, but not that of the internal "modules" derivation the function creates, which will get an invalid name like `@scope/foo-modules-0.0.1`.

I coped node2nix's pattern of replacing the characters with `_at_` and `_slash_`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
~- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41001
base-commit: 363363298c95e83c268f3a80c117818169954389
