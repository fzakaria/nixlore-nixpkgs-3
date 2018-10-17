From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] restic: 0.9.2 -> 0.9.3
Date: Wed, 17 Oct 2018 13:52:05 +0000
Message-ID: <48627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48627
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

restic recently switched to using Go 1.11 modules: https://github.com/restic/restic/pull/1920
I don't know any Go so tried to guess how to do that the right way in Nixpkgs. Please have a look.
Again: I have no idea whether I'm using `GO111MODULE` and `GOCACHE` the right way.

All I can say is that restic seems to run fine according to my short test.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after) **(new: 17178568, old: 16659688)**
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @adisbladis @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48627
base-commit: f6ded23889f652c6e46736eeb721104fbb92c888
