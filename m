From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R example fails with ld: library not found for -liconv
Date: Tue, 03 Jul 2018 07:04:39 +0000
Message-ID: <42902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42902
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am trying to run a Jupyter notebook using the example here: https://nixos.wiki/wiki/R#Jupyter_Notebook

### Steps to reproduce

```
nix-shell shellR.nix -I nixpkgs=https://github.com/nixos/nixpkgs-channels/archive/nixos-unstable-small.tar.gz
```

```
ld: library not found for -liconv
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [/nix/store/k3v4j8g34hznydwss2vdzlzin67yms3d-R-3.5.0/lib/R/share/make/shlib.mk:6: xts.so] Error 1
ERROR: compilation failed for package 'xts'
* removing '/nix/store/hincd8sigckq2clnha6pqh0ynv75acl1-r-xts-0.10-2/library/xts'
builder for ‘/nix/store/bhi6vdpvkv55xfm3jlwn9wkgn1sgipch-r-xts-0.10-2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/xyhb17jznly6shb5amhhbzrxlmsf6a11-R-3.5.0-wrapper.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/xyhb17jznly6shb5amhhbzrxlmsf6a11-R-3.5.0-wrapper.drv’ failed
/nix/var/nix/profiles/default/bin/nix-shell: failed to build all dependencies
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.3.0, macOS 10.13.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixpkgs-18.03pre122117.14df60d0db9"`
 - channels(dom): `"nixpkgs-18.09pre142380.23f2dfd9f5a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42902
