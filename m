From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bear: fix LD_PRELOAD error
Date: Thu, 01 Mar 2018 17:25:22 +0000
Message-ID: <36178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36178
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Bear wasn't able to execute properly. Each time I run it, I have this error:
```
[nix-shell:~/42/libft]$ bear make re
ERROR: ld.so: object '/nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11//nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11/lib/bear/libear.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11//nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11/lib/bear/libear.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11//nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11/lib/bear/libear.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11//nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11/lib/bear/libear.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11//nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11/lib/bear/libear.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11//nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11/lib/bear/libear.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11//nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11/lib/bear/libear.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11//nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11/lib/bear/libear.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
ERROR: ld.so: object '/nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11//nix/store/c5fmm1470zbsfrw2cysjsfcl4yihznhi-bear-2.3.11/lib/bear/libear.so' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
```
###### Things done

I just removed `CMAKE_INSTALL_PREFIX` in CMakeFiles.txt to avoid having twice the same prefix.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36178
base-commit: 8d3aa2f2b9e9ce8bb3e24468023af298fd72cdbb
