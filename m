From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python.withPackages: ignore collisions
Date: Tue, 29 Aug 2017 02:07:44 +0000
Message-ID: <28666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28666
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some Python packages have paths that will otherwise collide. As an example:
```
nix-build --no-out-link --expr '(import ./. {}).python.withPackages (ps: with ps; [pylint pytest])'
these derivations will be built:
  /nix/store/p45ffzp7h06vsp76lss76mvrz0xc10z2-python-2.7.13-env.drv
building path(s) ‘/nix/store/j1dvlk4207vi7szx41jjipbafyxyi6h7-python-2.7.13-env’
collision between `/nix/store/r8vhvakvxac14rggwfxddyqhhpwsn5pf-python2.7-logilab-common-0.63.2/bin/.pytest-wrapped' and `/nix/store/8mv8wrrmnads4lqmh0nic1xfdgwdvdxx-python2.7-pytest-3.0.7/bin/.pytest-wrapped'
builder for ‘/nix/store/p45ffzp7h06vsp76lss76mvrz0xc10z2-python-2.7.13-env.drv’ failed with exit code 25
error: build of ‘/nix/store/p45ffzp7h06vsp76lss76mvrz0xc10z2-python-2.7.13-env.drv’ failed
```
###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28666
base-commit: ea23f8bb079ef11c2d11859994d804c4e4940be5
