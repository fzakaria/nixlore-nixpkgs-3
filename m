From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] newsboat: clean up and fix on Darwin
Date: Mon, 22 Jan 2018 00:01:49 +0000
Message-ID: <34120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34120
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Build is currently broken on Darwin: https://hydra.nixos.org/build/67522006/nixlog/1
I am not able to test whether this actually fixes it.

Also, I noticed a `-DLOCALEDIR=\"/usr/share/locale\"` in the output of `make`.

Finally I followed some suggestions from @nicknovitski's [comment](https://github.com/NixOS/nixpkgs/pull/31719#issuecomment-346526046):
- copying `contrib/` to `$out` and
- adding him as a maintainer.

On a side note, can someone please close #31719?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @joachifm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34120
base-commit: 7dd50deae5a357d3e4679fdd43d7b04cce697ae9
