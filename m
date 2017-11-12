From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] racket: reenable docs by default
Date: Sun, 12 Nov 2017 09:26:50 +0000
Message-ID: <31556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31556
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

More than two years ago, @domenkozar disabled the documentation for racket in 89cec0c096d3b06c61553d616cabbab229ea616f because of intermittent build failures.  However this causes [problems with raco](https://github.com/NixOS/nixpkgs/pull/12611#issuecomment-261862944), of course disables documentation in drracket, and breaks the documentation and help functions in emacs.

It seems like the [build failures have been fixed now](https://github.com/racket/racket/commit/e0506038ba2a0ab1fda664aa6232964499a3c5b9#diff-dac9fee779d8a90655dc8bda889a7396).  So we should reenable docs by default.
cc maintainers @henrytill @vrthra

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31556
base-commit: 27d2eef21a7b3c85c7da4843f46a26dc59d572b3
