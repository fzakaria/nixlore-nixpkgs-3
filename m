From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luajit_2_0, luajit_2_1: bump to 2020-03-20, GC64 mode switch
Date: Sat, 18 Apr 2020 07:33:36 +0000
Message-ID: <85483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85483
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Follows "the plan": https://github.com/NixOS/nixpkgs/pull/77800#issuecomment-576295871
>* update luajit_2_1 to latest 2.1 branch and build it with -DLUAJIT_DISABLE_GC64 by default
>* add flag in luajit_2_1 package E.g. gc64 so packages like Minetest can use LJ_GC64 variant easily

LuaJIT didn't release for a long time, there are lots of stability fixes (especially for aarch64) and GC64 mode (no more memory limit on first 2G of process space) is finally usable for production but still disabled by default, it can be turned on by new `enableGC64` flag.

Heavy LuaJIT consumers like OpenResty are using latest git versions for stability and performance. It should be safe to use them for default LuaJIT interpreter.

Should solve #77800

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85483
base-commit: fa4747c38ad9d7678d2ab719d1faa9240101d752
