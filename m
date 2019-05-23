From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libglvnd broken on darwin
Date: Thu, 23 May 2019 01:16:13 +0000
Message-ID: <61921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61921
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`libglvnd` broken on darwin 
```
$ nix-build -A libglvnd
...
...
Patching '/nix/store/2b6vjnx5j11lbn1qn1c7lljx05igwb4x-libglvnd-1.0.0-dev/lib/pkgconfig/libglvnd.pc' includedir to output /nix/store/2b6vjnx5j11lbn1qn1c7lljx05igwb4x-libglvnd-1.0.0-dev
strip is /nix/store/dvpgjv19mqjkpb144p08350ynx12ww36-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/akvdrvqspfnfnsb1604ihknx5l47nk88-libglvnd-1.0.0/lib
patching script interpreter paths in /nix/store/akvdrvqspfnfnsb1604ihknx5l47nk88-libglvnd-1.0.0
strip is /nix/store/dvpgjv19mqjkpb144p08350ynx12ww36-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2b6vjnx5j11lbn1qn1c7lljx05igwb4x-libglvnd-1.0.0-dev/lib
patching script interpreter paths in /nix/store/2b6vjnx5j11lbn1qn1c7lljx05igwb4x-libglvnd-1.0.0-dev
/nix/store/s1yj8znw2qwlswy25h154ij17mm3q5fj-add-opengl-runpath/nix-support/setup-hook: line 24: patchelf: command not found
/nix/store/s1yj8znw2qwlswy25h154ij17mm3q5fj-add-opengl-runpath/nix-support/setup-hook: line 25: patchelf: command not found
builder for '/nix/store/i43ia8hkzykx1q0ziv5hspv2hr6mz4ik-libglvnd-1.0.0.drv' failed with exit code 127
error: build of '/nix/store/i43ia8hkzykx1q0ziv5hspv2hr6mz4ik-libglvnd-1.0.0.drv' failed
```
Related to https://github.com/NixOS/nixpkgs/pull/60985 
cc: @ambrop72
### Steps to reproduce
try to build libglvnd in https://github.com/NixOS/nixpkgs/commit/5b7dea196261231f29ff3e4f7eefb8b937915617

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61921
