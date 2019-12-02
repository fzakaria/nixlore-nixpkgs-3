From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust package fails to build after most recent nixos-unstable upgrade
Date: Mon, 02 Dec 2019 01:23:02 +0000
Message-ID: <74812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74812
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Currently:
 * nixpkgs-unstable = f97746ba2726128dcf40134837ffd13b4042e95d
 * nixos-unstable = 28cb34d538d1ebad82def13259246ea1d7e1277f

`wldash` will build against `nixpkgs-unstable`, but not `nixos-unstable`.

```
these derivations will be built:
  /nix/store/smhfxki9z925fc7l5n0gvxwc7kppga14-wldash-9233128b7c90537cb2157139a7ed1a3d0fbdfd8e.drv
building '/nix/store/smhfxki9z925fc7l5n0gvxwc7kppga14-wldash-9233128b7c90537cb2157139a7ed1a3d0fbdfd8e.drv'...
unpacking sources
unpacking source archive /nix/store/alzv1m0hx4kx4w639ik1ahc31hqz15rg-source
source root is source
unpacking source archive /nix/store/bs8s5qqbr7p13fdbvl6xrqrldw68ibfd-wldash-9233128b7c90537cb2157139a7ed1a3d0fbdfd8e-vendor
patching sources
configuring
building
++ env CC_x86_64-unknown-linux-gnu=/nix/store/l2sqva7kzr8y68lji2aajk2s8017jyq4-gcc-wrapper-8.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/l2sqva7kzr8y68lji2aajk2s8017jyq4-gcc-wrapper-8.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/l2sqva7kzr8y68lji2aajk2s8017jyq4-gcc-wrapper-8.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/l2sqva7kzr8y68lji2aajk2s8017jyq4-gcc-wrapper-8.3.0/bin/c++ cargo build --release --target x86_64-unknown-linux-gnu --frozen
error: failed to load source for a dependency on `alsa`

Caused by:
  Unable to update registry `https://github.com/rust-lang/crates.io-index`

Caused by:
  failed to update replaced source registry `https://github.com/rust-lang/crates.io-index`

Caused by:
  failed to parse manifest at `/build/wldash-9233128b7c90537cb2157139a7ed1a3d0fbdfd8e-vendor/winapi-i686-pc-windows-gnu/Cargo.toml`

Caused by:
  virtual manifests must be configured with [workspace]
builder for '/nix/store/smhfxki9z925fc7l5n0gvxwc7kppga14-wldash-9233128b7c90537cb2157139a7ed1a3d0fbdfd8e.drv' failed with exit code 101
error: build of '/nix/store/smhfxki9z925fc7l5n0gvxwc7kppga14-wldash-9233128b7c90537cb2157139a7ed1a3d0fbdfd8e.drv' failed

```

you can repro this by running:
```
git clone https://github.com/colemickens/nixpkgs-wayland
cd nixpkgs-wayland
nix-shell
./update
```
and see the wldash failure.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74812
