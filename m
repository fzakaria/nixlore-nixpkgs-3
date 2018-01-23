From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] icu: fix include path returned by icu-config
Date: Tue, 23 Jan 2018 20:40:12 +0000
Message-ID: <34204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34204
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`icu-config --cppflags` returns an incorrect include path pointing to the `out` output while the includes are in the `dev` output.
```
$ nix-shell -p icu.dev --run "icu-config --cppflags"
-I/nix/store/5bp445w0c6l8ng28yrb3k4cw58wq8kcx-icu4c-59.1/include
$ ls /nix/store/5bp445w0c6l8ng28yrb3k4cw58wq8kcx-icu4c-59.1/include
ls: cannot access '/nix/store/5bp445w0c6l8ng28yrb3k4cw58wq8kcx-icu4c-59.1/include': No such file or directory
```
Fortunately, most nix builds are not affected by this bug because they get the correct include path via the `NIX_CFLAGS_COMPILE` variable. But this is still broken and can potentially lead to further breakage and suffering, so let's fix it. :)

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34204
base-commit: 970511639b2edd1fcc69fbf1e414e7e23d6fca6a
