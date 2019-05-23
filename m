From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.imgaug doesn't build due to missing dependencies
Date: Thu, 23 May 2019 06:10:17 +0000
Message-ID: <61936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61936
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With the latest update on imgaug. The 0.2.8 version doesn't build.

It reports an error from 19.03:

```
Collecting opencv-python (from imgaug==0.2.8)
  Could not find a version that satisfies the requirement opencv-python (from imgaug==0.2.8) (from versions: )
No matching distribution found for opencv-python (from imgaug==0.2.8)
```

From master it reports:

```
Collecting imageio (from imgaug==0.2.8)
  Could not find a version that satisfies the requirement imageio (from imgaug==0.2.8) (from versions: )
No matching distribution found for imageio (from imgaug==0.2.8)
builder for '/nix/store/1v8vnhvc2z475czbywmnn231nz7chh09-python3.7-imgaug-0.2.8.drv' failed with exit code 1
error: build of '/nix/store/1v8vnhvc2z475czbywmnn231nz7chh09-python3.7-imgaug-0.2.8.drv' failed
```

### Steps to reproduce

Try building `pkgs.python3Packages.imgaug` from the latest master/19.03.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.31, Formbay ML 2 A, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61936
