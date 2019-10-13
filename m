From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meli: init at pre-alpha-0.3.2
Date: Sun, 13 Oct 2019 07:40:30 +0000
Message-ID: <69169.c541395231@nixpkgs.nixlore.dev>
In-Reply-To: <69169@nixpkgs.nixlore.dev>
References: <69169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69169#issuecomment-541395231
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0x4A6F please ff-pull from https://github.com/matthiasbeyer/nixpkgs/tree/master-meli - I fixed the hashes for the derivation.

Though, my build still fails, with:

```
these derivations will be built:
  /nix/store/h3chyx3vlf0icdxlpfhl1wa33wh91kg2-meli-pre-alpha-0.3.2.drv
building '/nix/store/h3chyx3vlf0icdxlpfhl1wa33wh91kg2-meli-pre-alpha-0.3.2.drv'...
unpacking sources
unpacking source archive /nix/store/gwcb2gsq1c5lfyfm7pdkcnldddgw77qn-meli-b7edec0
source root is meli-b7edec0
unpacking source archive /nix/store/fvxz7kh6z9jk40cq47rpap7dfnv0x1iy-meli-pre-alpha-0.3.2-vendor
patching sources
configuring
building
++ env CC_x86_64-unknown-linux-gnu=/nix/store/7hzmz83nv8khpwsk858yaac7y3idh0a7-gcc-wrapper-8.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/7hzmz83nv8khpwsk858yaac7y3idh0a7-gcc-wrapper-8.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/7hzmz83nv8khpwsk858yaac7y3idh0a7-gcc-wrapper-8.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/7hzmz83nv8khpwsk858yaac7y3idh0a7-gcc-wrapper-8.3.0/bin/c++ cargo build --release --target x86_64-unknown-linux-gnu --frozen
error: the lock file /build/meli-b7edec0/Cargo.lock needs to be updated but --frozen was passed to prevent this
builder for '/nix/store/h3chyx3vlf0icdxlpfhl1wa33wh91kg2-meli-pre-alpha-0.3.2.drv' failed with exit code 101
error: build of '/nix/store/h3chyx3vlf0icdxlpfhl1wa33wh91kg2-meli-pre-alpha-0.3.2.drv' failed
```
