From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.openstack-image: Fails due to closure download
Date: Sun, 02 Feb 2020 17:43:42 +0000
Message-ID: <79100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79100
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The openstack-image `userdata` test does not succeed.

I tried to debug it and what i have seen is that the `nixos-rebuild switch` step with the configuration that comes from the `userData` attribute tries to download things (`stdenv-linux`) that have not been part of the base-image closure.

I tried to put `stdenv` into the base image, but that didn't work.

**To Reproduce**
Steps to reproduce the behavior:
```bash
nix-build nixos/tests/openstack-image.nix -A userdata
```

**Expected behavior**

Test succeeds


cc devs who touched this test: @nlewo @thefloweringash

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79100
