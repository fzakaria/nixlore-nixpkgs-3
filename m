From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nodejs: 9.2.0 -> 9.3.0, libuv: 1.16.1 -> 1.18.0
Date: Thu, 14 Dec 2017 22:41:26 +0000
Message-ID: <32686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32686
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Making `nodejs_9_x` up-to-date.

###### Things done

nodejs 9.3.0 didn't compile using libuv 1.16.1, so I've also upgraded libuv. libuv has a lot of dependencies, which I haven't all build yet. A previous PR for nodejs 9 and libuv seemed to be building fine.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` (tried using `nix-shell -p nox --run "nox-review wip --against upstream/master"`, but fails due to using Nix 1.12pre4911_b30d1e7). Manually tested the following:
  - [x] neovim
  - [x] nodejs_9_x
  - [ ] pixie
  - [ ] neovim
  - [ ] libwebsockets
  - [ ] cmake
  - [ ] ... others
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32686
base-commit: 0f2a1e9ef9ac15fc025c5e7b1c46ea8c8815dd39
