From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gmsh fails to run due to missing shared library
Date: Wed, 23 May 2018 09:14:12 +0000
Message-ID: <40976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40976
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When running `gmsh`, the following error appears:
```
gmsh: error while loading shared libraries: libgfortran.so.4: cannot open shared object file: No such file or directory
```
The program  does not run, the error causes it to terminate.

### Steps to reproduce
In a shell on a linux machine:
```
nix-env -iA nixos.gmsh
gmsh
```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0, NixOS, 18.03.132336.ef74cafd3e5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132336.ef74cafd3e5"`
 - channels(wucke13): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40976
