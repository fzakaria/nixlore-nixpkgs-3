From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] erlangR19: init at 19.0.2
Date: Wed, 20 Jul 2016 09:08:33 +0000
Message-ID: <17123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17123
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add an Erlang 19.x package.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Add R19.nix, based on @binarin's R18.nix.

N.B. erlang/otp#1023 obviated the need for [`rmAndPwdPatch`](https://github.com/binarin/nixpkgs/blob/3f753083f2ceb863bdba43956a115d1b738244ad/pkgs/development/interpreters/erlang/R18.nix#L45-L48) in R19.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17123
base-commit: 659a3bc89bb4b54b9a47c5a0a241ed2835c35c6b
