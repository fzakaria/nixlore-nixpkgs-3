From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rapid-photo-downloader / rawkit: fails to build
Date: Mon, 04 Mar 2019 11:56:46 +0000
Message-ID: <56815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56815
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Rapid Photo Downloader depends on the Python library rawkit for bindings to libraw.

Rawkit fails to build due to test failures.

### Steps to reproduce

1. nix-shell -p rapid-photo-downloader

Rawkit's check phase blows up with:

```
[...]
tests/unit/options_test.py:62: RuntimeError
===================== 1 failed, 52 passed in 0.30 seconds ======================
builder for '/nix/store/zqgarbyc2f930h3gdw438zpd87nn6abv-python3.7-rawkit-0.6.0.drv' failed with exit code 1
cannot build derivation '/nix/store/z6hljn124mjnry4iigja9mcj4jfjwpi4-rapid-photo-downloader-0.9.13.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z6hljn124mjnry4iigja9mcj4jfjwpi4-rapid-photo-downloader-0.9.13.drv' failed
```

## Proposed Fix

Rawkit is unmaintained, but has merged fixes into its master branch since its last release.

Using the current `master` branch of https://github.com/photoshell/rawkit works.

Note, rawkit's master branch also requires adding the Python package `numpy` to `buildInputs`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.13, NixOS, 19.09.git.80812af (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre170705.1233c8d9e9b"`
 - channels(dan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56815
