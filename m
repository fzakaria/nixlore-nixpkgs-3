From: "ahiaao" <ahiaao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3d does not build
Date: Sun, 01 Dec 2019 23:18:09 +0000
Message-ID: <74809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74809
X-GitHub-Login: ahiaao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
k3d does not build. I ran a bisect and found that k3d stopped building after 29d40ef73562f0a2180dbdf56ad2960824bd7791 (imagemagick: 6.9.9-34 -> 6.9.10-68 (security))

Build failure from hydra https://hydra.nixos.org/build/107206939

>Module k3d-imagemagick-io.module: /nix/store/fs6wdhwi4rfiyc62w94wdf9bzmwa9hzd-gcc-6.5.0-lib/lib/libstdc++.so.6: version `CXXABI_1.3.11' not found (required by /nix/store/xani7qx16vwl3hn1n8x0a8dimrzcp76i-libheif-1.5.0/lib/libheif.so.1)

**To Reproduce**
Steps to reproduce the behavior:
1. nix-build -A k3d

**Expected behavior**
To build

Maintainer information: 
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: k3d
# a list of nixos modules affected by the problem
module: @7c6f434c 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74809
