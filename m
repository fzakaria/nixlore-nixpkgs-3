From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildEnv fails when merging a directory with a broken symlink
Date: Sun, 15 Mar 2020 21:48:17 +0000
Message-ID: <82685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82685
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
buildEnv fails with a misleading error message when a broken symlink conflicts with a directory.

**To Reproduce**
Steps to reproduce the behavior:
1. create a file test.nix at the root of nixpkgs:
```
with import ./. { config.allowUnfree = true; };
buildEnv {
  name = "whatever";
  paths = [ clementineUnfree baobab ];
}

```
2. Run
```$  nix-build test.nix
these derivations will be built:
  /nix/store/9mp5bg8bqkjc2lk890l0glwz5ws2ndkr-whatever.drv
building '/nix/store/9mp5bg8bqkjc2lk890l0glwz5ws2ndkr-whatever.drv'...
Use of uninitialized value $stat1 in numeric ne (!=) at /nix/store/ms37lck4253pfyn4h5kdjxv860cxzp36-builder.pl line 94.
Use of uninitialized value $stat1 in bitwise and (&) at /nix/store/ms37lck4253pfyn4h5kdjxv860cxzp36-builder.pl line 95.
different permissions in `/nix/store/zig3h5zzb7m8rzx1w5z1ppbngip4xs69-clementine-blob-1.3.1/share/applications' and `/nix/store/6x6bhzy9xk1cf7z2k9xl448fm4ypdag1-baobab-3.34.0/share/applications': 0000 <-> 0555 at /nix/store/ms37lck4253pfyn4h5kdjxv860cxzp36-builder.pl line 95.
collision between `/nix/store/6x6bhzy9xk1cf7z2k9xl448fm4ypdag1-baobab-3.34.0/share/applications' and `/nix/store/zig3h5zzb7m8rzx1w5z1ppbngip4xs69-clementine-blob-1.3.1/share/applications'
builder for '/nix/store/9mp5bg8bqkjc2lk890l0glwz5ws2ndkr-whatever.drv' failed with exit code 2
error: build of '/nix/store/9mp5bg8bqkjc2lk890l0glwz5ws2ndkr-whatever.drv' failed
```
**Expected behavior**
The broken symlink should be ignored, or a nice explanatory error message should be printed. Notably, it should not be said that the broken symlink has 000 permissions, which is impossible in the store I think.

**Additional context**
clementineUnfree contains a broken symlink: (will open a PR to fix shortly)
```$  ls -l /nix/store/6x6bhzy9xk1cf7z2k9xl448fm4ypdag1-baobab-3.34.0/share/applications /nix/store/zig3h5zzb7m8rzx1w5z1ppbngip4xs69-clementine-blob-1.3.1/share/applications
lrwxrwxrwx 2 root root 19  1 janv.  1970 /nix/store/zig3h5zzb7m8rzx1w5z1ppbngip4xs69-clementine-blob-1.3.1/share/applications -> /share/applications

/nix/store/6x6bhzy9xk1cf7z2k9xl448fm4ypdag1-baobab-3.34.0/share/applications:
total 20
-r--r--r-- 3 root root 17353  1 janv.  1970 org.gnome.baobab.desktop
```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.8, NixOS, 20.03beta570.730453919bd (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03beta570.730453919bd, nixos-hardware, nixos-unstable-20.09pre216896.0729b8c55e0"`
 - channels(symphorien): `"home-manager-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: buildEnv
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82685
