From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] futhark: init at 0.6.2
Date: Fri, 20 Jul 2018 22:24:04 +0000
Message-ID: <43865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Predicate to be able to demonstrate how well Nix can work as Futhark's package manager for https://www.reddit.com/r/ProgrammingLanguages/comments/90fnop/the_future_futhark_package_manager/

Edit: It's live :) https://github.com/infinisil/futharknixdemo

Tested with a simple compilation and run. It needed some fancy gcc `NIX_` stuff to work, @cleverca22 helped a lot with that on IRC :).

It's a Haskell package not present in hackage. I used cabal2nix to generate a file with the dependencies and made the updating process automated via a small script.

Ping @peti @domenkozar for Haskell

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43865
base-commit: c4afb45af52ab976e2ee18fb1cf06531e0fd35e1
