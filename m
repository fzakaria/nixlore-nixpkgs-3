From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gitkraken: 5.0.4 -> 6.0.0
Date: Thu, 20 Jun 2019 04:10:59 +0000
Message-ID: <63550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63550
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- A new major release for GitKraken is now available

###### Things done
- Bump GitKraken to 6.0.0
- Add new dependency on libuuid (libuuid.so.1)
- Add new dependency on at_spi2_atk (libatk-bridge-2.0.so.0)

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Closure size is slightly larger now
```
$ nix path-info -S /nix/store/b566xa8w0apraw2v826jd6c9sv3h2kxi-gitkraken-5.0.4
/nix/store/b566xa8w0apraw2v826jd6c9sv3h2kxi-gitkraken-5.0.4       706752728

$ nix path-info -S /nix/store/56j0aq1wqf86sv21jr4xhmsxrr1wha8a-gitkraken-6.0.0
/nix/store/56j0aq1wqf86sv21jr4xhmsxrr1wha8a-gitkraken-6.0.0       929702928
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63550
base-commit: 2f6023bf8a5942092aa0675efd5a10974dfce800
