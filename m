From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tdb: 1.3.16 -> 1.3.18
Date: Sat, 07 Dec 2019 18:00:50 +0000
Message-ID: <75167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75167
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
sssd requires it when using Active Directory, otherwise we get:
```
[   52.702464] sssd_be[804]: Unable to load module [ad] with path [/nix/store/kcaid7ypwfk896awy5qwyvamdpqfzwd9-sssd-1.16.4/lib/sssd/libsss_ad.so]: /nix/store/7cslafmwm9qiar8yn5q227r61ycifqpi-tdb-1.3.16/lib/libtdb.so.1: version `TDB_1.3.17' not found (required by /nix/store/sm41fp80ilnshgwjj8yzs9s4v4bkpcki-samba-4.10.10/lib/libsmbconf.so.0)
```
Note that is not the latest version. The new one is more complex to update. It requires some python stuff. At least with 1.3.18 I can play with sssd.

I'm working on a nixos test to catch if sssd doesn't start but it will be for later.

#58380 will bring tdb to >= 1.4.0 if merged eventually.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I only tested nixos/tests/samba.nix as I wasn't able to find out other tests depending on tdb.

I did join a samba active directory (that I set up for testing) with this.

/nix/store/7cslafmwm9qiar8yn5q227r61ycifqpi-tdb-1.3.16	  94.1M
/nix/store/kac47wii2ml0x62wpzcr35x40mwrfvjg-tdb-1.3.18	  94.1M

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75167
base-commit: 1d41c6eca74724c7ab02ef2a4b4f5ebf1b048ed5
