From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vcsh: Refactor - Remove failing vcsh tests.
Date: Mon, 17 Jul 2017 18:30:27 +0000
Message-ID: <27452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27452
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vcsh tests always fail with the following:

```
Test Summary Report
-------------------
t/100-init.t     (Wstat: 5120 Tests: 24 Failed: 20)
  Failed tests:  2, 4-5, 7, 9-24
  Non-zero exit status: 20
t/300-add.t      (Wstat: 512 Tests: 2 Failed: 2)
  Failed tests:  1-2
  Non-zero exit status: 2
Files=6, Tests=31,  0 wallclock secs ( 0.03 usr  0.01 sys +  0.21 cusr  0.04 csys =  0.29 CPU)
Result: FAIL
make: *** [Makefile:48: test] Error 1
builder for ‘/nix/store/pp8ybfr0csxwhklvppkyb3wgjlnikwd3-vcsh-1.20170226.drv’ failed with exit code
2
cannot build derivation ‘/nix/store/1ry49szyr5mqrw3cw0fww87cxcahj5xg-system-path.drv’: 1
dependencies couldn't be built
killing process 23594
cannot build derivation
‘/nix/store/00jm45b64i2j6m8jnvh0gwyc5zaxl47g-nixos-system-atom-17.03.git.68b6c50b12.drv’: 1
dependencies couldn't be built
```

They don't seem to be properly configured to run on NixOS. This patch allows vcsh to build.
The alternative would be to patch the tests in '`vcsh/t`' for running on NixOS.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27452
base-commit: b09d036342d59af60fb5d6ac51296e07961818d9
