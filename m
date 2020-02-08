From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The package amdgpu-pro is packaged for any kernel version even though kernel version is fixed
Date: Sat, 08 Feb 2020 20:15:58 +0000
Message-ID: <79562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79562
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The kernel version for amdgpu-pro is fixed to kernel 4.9 in `nixos/modules/hardware/video/amdgpu-pro.nix` but also listed under `linuxPackagesFor` in `pkgs/top-level/all-packages.nix` this results in packages generated for each kernel in nixos. This is not a real problem, but is confusing when searching for amdgpu-pro packages in nixpkgs.

@corngood I think this could be resolved by removing amdgpu-pro from the `linuxPackagesFor` function, but I don't know if this is a correct approach. I also might have misunderstood the module system (I haven't worked with it yet).

**To Reproduce**
Steps to reproduce the behavior:
1. `nix search amdgpu-pro`

**Expected behavior**
Only the supported kernel version should be generated

**Additional context**
I tried building amdgpu-pro with a 5.4 kernel, but this results in many different compile-time errors (I can provide some, but I don't think they will be of much help).

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.15, NixOS, 19.09.1977.1dadefec574 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(holger): `""`
 - channels(root): `"nixos-19.09.1977.1dadefec574, old-18.09.2574.a7e559a5504, unstable-20.03pre208261.9beb0d1ac2e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- amdgpu-pro
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79562
