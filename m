From: "HaoZeke" <HaoZeke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python scripts can't access global site package dir
Date: Thu, 14 Dec 2017 21:18:48 +0000
Message-ID: <32682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32682
X-GitHub-Login: HaoZeke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I recognize that this is by design, however I have to install a python script from inside a regular build, and I can't seem to manage to install it.

Exact error:

```bash
installing lammps.py in Python site-packages dir
running install
running build
running build_py
creating build
creating build/lib
copying lammps.py -> build/lib
running install_lib
copying build/lib/lammps.py -> /nix/store/pjxvh01jhjm9m62lwm5vbnn0ml5xd35s-python-2.7.14/lib/python2.7/site-packages
Installation into global site-packages dir failed.
Trying user site dir /homeless-shelter/.local/lib/python2.7/site-packages now.
running install
Installation into user site package dir failed.
Go to ../python and install manually.
'lmp_mpi' -> '/nix/store/gz9shiwih1jzm0fbp10isn7m885rd4n7-lammps-2017-10-23/bin/lammps'
'liblammps.so' -> '/nix/store/gz9shiwih1jzm0fbp10isn7m885rd4n7-lammps-2017-10-23/lib/liblammps.so'
'liblammps_mpi.so' -> '/nix/store/gz9shiwih1jzm0fbp10isn7m885rd4n7-lammps-2017-10-23/lib/liblammps_mpi.so'
```

### Steps to reproduce

Try using the attached lammps build script.
[default.txt](https://github.com/NixOS/nixpkgs/files/1560751/default.txt)

## Technical details

```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.3-1-zen, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(haozeke): `"nixpkgs-18.03pre122585.b212125b541"`
 - nixpkgs: `/home/haozeke/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32682
