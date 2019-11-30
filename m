From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jupyter nbextensions stopped working in 19.09
Date: Sat, 30 Nov 2019 19:55:56 +0000
Message-ID: <74746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74746
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Jupyter notebook extensions such as [RISE](https://github.com/damianavila/RISE) worked in 19.03 but have stopped working in 19.09.

**To Reproduce**

Steps to reproduce the behavior:
1. Create `nixos1903.nix` with the following contents:
```nix
let
  nixpkgs-src = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs-channels/tarball/3ead845da927f9fed0d0f52a9c32dde2ce548873";
    sha256 = "10ycdjr32zxfyqfq1qgkgxzfbig819y664mk1l7a6bvk6077c4xp";
  };
  pkgs = import nixpkgs-src {};
  rise = pythonPackages: pythonPackages.buildPythonPackage rec {
      pname = "rise";
      version = "5.6.0";
      name = "${pname}-${version}";
      src = builtins.fetchurl {
        url = "https://files.pythonhosted.org/packages/source/r/${pname}/${name}.tar.gz";
        sha256 = "09lfcm2zdi5k11af5c5nx4bnx2vr36z90skw0jp3mri7pqymrr1b";
      };
      propagatedBuildInputs = [ pythonPackages.notebook ];
    };
in pkgs.mkShell {
  buildInputs = [
    (pkgs.python3.withPackages (p: [ p.notebook (rise p) ]))
  ];
}
```
2. `nix-shell nixos1903.nix --run 'jupyter notebook'`
3. Create a new Python notebook
4. Note the presence of the RISE button in the toolbar and click to confirm that it works.
5. Create `nixos1909.nix` with the following contents:
```nix
let
  nixpkgs-src = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs-channels/tarball/dae3575cee5b88de966d06b11861c602975cb23a";
    sha256 = "0zv948jsw313fmwz3rbwna92hijq8ji3dqlzhliwkvxl1adh8pbg";
  };
  pkgs = import nixpkgs-src {};
  rise = pythonPackages: pythonPackages.buildPythonPackage rec {
      pname = "rise";
      version = "5.6.0";
      name = "${pname}-${version}";
      src = builtins.fetchurl {
        url = "https://files.pythonhosted.org/packages/source/r/${pname}/${name}.tar.gz";
        sha256 = "09lfcm2zdi5k11af5c5nx4bnx2vr36z90skw0jp3mri7pqymrr1b";
      };
      propagatedBuildInputs = [ pythonPackages.notebook ];
    };
in pkgs.mkShell {
  buildInputs = [
    (pkgs.python3.withPackages (p: [ p.notebook (rise p) ]))
  ];
}
```
6. `nix-shell nixos1909.nix --run 'jupyter notebook'`
7. Create a new Python notebook
8. Note the absence of the RISE button in the toolbar

**Expected behavior**

The RISE toolbar should show up on the toolbar when using NixOS 19.09.

**Screenshots**

![jupyter-toolbar](https://user-images.githubusercontent.com/1525767/69905425-540bf480-1381-11ea-90c3-b26c20ef8d98.png)


**Additional context**
Add any other context about the problem here.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.84, NixOS, 19.09.1320.4ad6f1404a8 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(vaibhavsagar): `"nixpkgs-18.03.131807.489a14add9a"`
 - channels(root): `"nixos-19.09.1320.4ad6f1404a8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74746
