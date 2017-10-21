From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] steam-chrootenv: change curl to gnutls, add libtbb
Date: Sat, 21 Oct 2017 14:33:56 +0000
Message-ID: <30653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30653
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Civilization: Beyond Earth complains about two missing libraries when attempting to launch it.
One complaint is solved by compiling libcurl with gnutls support instead of openssl, which probably makes sense because it's the Ubuntu default AFAIK. The other is because our runtime doesn't include libtbb. This PR adds libtbb to nixpkgs, and modifies Steam's chroot curl to be compiled with gnutls support. Together, the three commits allow Civ: BE to launch when using the native runtime instead of Steam's.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30653
base-commit: 01e47d6bb5379cf78c5c72276a88e8219dd829e9
