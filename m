From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3[7,8]Packages.scipy fails to build on master
Date: Mon, 20 Apr 2020 21:15:06 +0000
Message-ID: <85637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85637
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
``python37Packages.scipy`` build fails on master commit.
https://github.com/NixOS/nixpkgs/commit/3bbd074217cd11b6e14abec24655091b83aacc6f

**To Reproduce**
Steps to reproduce the behavior:
1. ``git checkout 3bbd074217cd11b6e14abec24655091b83aacc6f``
2. ``nix-build -A python37Packages.scipy``

**Expected behavior**
Clean build

**Screenshots**
Looks like it can't find the lapack/blas libraries using numpy build system.

**Additional context**
Running ``nix-bisect`` currently, will update when get results.
Obviously affects most python packages, due to widespread numpy/scipy dependencies

**Notify maintainers**
@FRidh 
(waiting on ``nix-bisect`` to find super-dependency that changed to notify that maintainer)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3.pkgs.scipy
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85637
