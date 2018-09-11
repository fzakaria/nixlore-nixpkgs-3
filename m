From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/initrd: Add thin-provisioning-tools binaries
Date: Tue, 11 Sep 2018 19:23:27 +0000
Message-ID: <46541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46541
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This enables usage of thin and cache volumes without ugly hacks (see #15516). With my conifiguration on 18.03, size of initrd before this change is 12470611 and after is 13542353, only 8.6% increase.

These files are added to extra-utils:
```
lrwxrwxrwx      11 result/bin/cache_check -> pdata_tools
lrwxrwxrwx      11 result/bin/cache_dump -> pdata_tools
lrwxrwxrwx      11 result/bin/cache_metadata_size -> pdata_tools
lrwxrwxrwx      11 result/bin/cache_repair -> pdata_tools
lrwxrwxrwx      11 result/bin/cache_restore -> pdata_tools
lrwxrwxrwx      11 result/bin/era_check -> pdata_tools
lrwxrwxrwx      11 result/bin/era_dump -> pdata_tools
lrwxrwxrwx      11 result/bin/era_invalidate -> pdata_tools
lrwxrwxrwx      11 result/bin/era_restore -> pdata_tools
-r-xr-xr-x 1350576 result/bin/pdata_tools
lrwxrwxrwx      11 result/bin/thin_check -> pdata_tools
lrwxrwxrwx      11 result/bin/thin_delta -> pdata_tools
lrwxrwxrwx      11 result/bin/thin_dump -> pdata_tools
lrwxrwxrwx      11 result/bin/thin_ls -> pdata_tools
lrwxrwxrwx      11 result/bin/thin_metadata_size -> pdata_tools
lrwxrwxrwx      11 result/bin/thin_repair -> pdata_tools
lrwxrwxrwx      11 result/bin/thin_restore -> pdata_tools
lrwxrwxrwx      11 result/bin/thin_rmap -> pdata_tools
lrwxrwxrwx      11 result/bin/thin_trim -> pdata_tools
-r-xr-xr-x    7016 result/lib/libaio.so.1
-r-xr-xr-x  221072 result/lib/libexpat.so.1
-r--r--r--  100608 result/lib/libgcc_s.so.1
-r-xr-xr-x 1558864 result/lib/libstdc++.so.6
```
Fixes #15516

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46541
base-commit: eae589058c12d2470ef7948eb4158f42382b03ec
