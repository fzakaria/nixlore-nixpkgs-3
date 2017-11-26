From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cairomm library has the wrong include paths
Date: Sun, 26 Nov 2017 16:01:34 +0000
Message-ID: <32079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32079
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This might just be me not understanding how to develop c++ programs with nixos.
Nevertheless here goes:

My program includes the Cairomm library.
But it fails to compile with the following error:
```
In file included from ../cairosurface/CairoContext.h:5:0,
                 from CairoSurface.cpp:3:
/nix/store/iv4n9f1lmq1is9v4bdh08g5aa94qj05a-cairomm-1.12.0-dev/include/cairomm-1.0/cairomm/cairomm.h:34:27: fatal error: cairommconfig.h: No such file or directory
 #include <cairommconfig.h>
```
### Steps to reproduce

Try to compile any program that uses cairomm like so:
```
#include <cairomm-1.0/cairomm/cairomm.h>
```
The problem seems to be that GCC uses the include path:
```
/nix/store/iv4n9f1lmq1is9v4bdh08g5aa94qj05a-cairomm-1.12.0-dev/include
```
However all the cairomm headers are under:
```
/nix/store/iv4n9f1lmq1is9v4bdh08g5aa94qj05a-cairomm-1.12.0-dev/include/cairomm-1.0/cairomm/
```
And cairomm assumes your include path is:
```
/nix/store/iv4n9f1lmq1is9v4bdh08g5aa94qj05a-cairomm-1.12.0-dev/include/cairomm-1.0/
```
So all cairomm header refer to the other headers like so:
```#include <cairomm/device.h>```
But that can't work, it needs to be
```#include <cairomm-1.0/cairomm/device.h>```
Or the include path in nixos needs to be changed such that it becomes:
```
/nix/store/iv4n9f1lmq1is9v4bdh08g5aa94qj05a-cairomm-1.12.0-dev/include/cairomm-1.0/
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.65, NixOS, 17.09.2182.7f6f0c49f0 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - channels(stijn): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32079
