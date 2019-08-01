From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: s3ql fails to build
Date: Thu, 01 Aug 2019 21:49:04 +0000
Message-ID: <65753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65753
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `s3ql` package fails to build

**To Reproduce**
Steps to reproduce the behavior:
1. Add `pkgs.s3ql` to `environment.systemPackages`
2. Run `nixos-rebuild switch`

**Expected behavior**
The `s3ql` package is available on the system.

**Additional context**

The following output is given by `nixos-rebuild switch`

```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/an5qzdjlb6mj6844kp48h0a6d11k3lrh-s3ql-2.26.drv
  /nix/store/4gd57adyafvr7rxyfj7m1kq56p1f7xf0-system-path.drv
  /nix/store/dz77jlp8am45jwvvipn3p0n5sfm75vzh-dbus-1.drv
  /nix/store/ssy2q20b0wmlb8k3rzib2inz6czfj8i8-unit-dbus.service.drv
  /nix/store/42nvqz9q276xzkb2lbqa9306nk0nal8y-user-units.drv
  /nix/store/clxy0bgfzhvi6pnzg0vzyl5j19hfvj3h-unit-systemd-fsck-.service.drv
  /nix/store/hnfpx1drqjhmmbmrwnm86y93grljv46l-unit-dbus.service.drv
  /nix/store/w4psfv24520ibj8l7iwnbm55rh3fsvm6-unit-polkit.service.drv
  /nix/store/76nwcd3cqn2pp5a60acnhpj7w0g5ncdw-system-units.drv
  /nix/store/265h5996w1a7kxdjhjhacq0dap0gfj2q-etc.drv
  /nix/store/xq7h6krqx10d8gbn7rxwrc3i3mh3j5xz-nixos-system-unnamed-19.03.172286.8ea36d73256.drv
building '/nix/store/an5qzdjlb6mj6844kp48h0a6d11k3lrh-s3ql-2.26.drv'...
unpacking sources
unpacking source archive /nix/store/x8xcmsfwswi363ilwffqsm7d5cgpzbwl-s3ql-2.26.tar.bz2
source root is s3ql-2.26
setting SOURCE_DATE_EPOCH to timestamp 1520163066 of file s3ql-2.26/src/s3ql.egg-info/top_level.txt
patching sources
configuring
building
running build_cython
Cython needs to be installed for this command
builder for '/nix/store/an5qzdjlb6mj6844kp48h0a6d11k3lrh-s3ql-2.26.drv' failed with exit code 1
cannot build derivation '/nix/store/4gd57adyafvr7rxyfj7m1kq56p1f7xf0-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xq7h6krqx10d8gbn7rxwrc3i3mh3j5xz-nixos-system-unnamed-19.03.172286.8ea36d73256.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xq7h6krqx10d8gbn7rxwrc3i3mh3j5xz-nixos-system-unnamed-19.03.172286.8ea36d73256.drv' failed
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.35, NixOS, 19.03.172286.8ea36d73256 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: s3ql
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65753
