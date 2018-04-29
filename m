From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_ldb:_1.1.27_=E2=86=92_1.1.31?=
Date: Sun, 29 Apr 2018 06:10:48 +0000
Message-ID: <39669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39669
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

To fix #39572. To use sssd with the "ad" module for Active Directory and get rid of the `Unable to load module [ad] with path [/nix/store/i6zipl5jip4g8aisiihmac64h87ahq35-sssd-1.16.0/lib/sssd/libsss_ad.so]: /nix/store/dpp213nfxlnk2mrdw9965rji6y7rv4hz-ldb-1.1.27/lib/libldb.so.1: version `LDB_1.1.30' not found (required by /nix/store/b55k15898pk07pww1cnvq5awn04k3ddc-samba-4.7.6/lib/samba/libldbsamba-samba4.so)` error.

I thought I could write a test with a minimal sssd config file using the ad module but I was having some `Failed to read keytab [default]: No such file or directory` error while running the test. I'm wondering if it's because the vm didn't join a domain with "net ads join".

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39669
base-commit: 7b6433b0eb3f1acf03b964636ef1bd12fac0bda5
