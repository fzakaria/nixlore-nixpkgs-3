From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux kernel generic: use passAsFile for kernelConfig
Date: Mon, 09 Apr 2018 01:40:47 +0000
Message-ID: <38626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38626
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise get the error 'Argument list too long' when running builder
with a very long kernelConfig

###### Motivation for this change
I have a Very Big kernelConfig, because I want DEBUG_INFO so need to rebuild but don't want to spend too long rebuilding (so doing a minimalistic kernel with thousands of 'foo n' options) and that seemed simpler than manual-config.nix at the time.

Also, hi! Nix looks great except for building a custom kernel :P
I couldn't find any "proper" test for this but I think that won't cause too many side effect out of the building the kernel config itself, which appears to work for me (still fiddling with the config itself but it finds the file etc)
The only arguable point is that I make a hardlink (cp -l), not sure what's recommended there but it should work on all platforms nix targets, probably?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] (probably) Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38626
base-commit: 9392b10d4afdc606e7b71767475974bb69f9c1ca
