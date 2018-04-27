From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vivaldi-ffmpeg-codecs build fails
Date: Fri, 27 Apr 2018 07:25:21 +0000
Message-ID: <39590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39590
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I try to install vivaldi-ffmpeg-codecs, it tries to build it —
```
In file included from ../../buildtools/third_party/libc++/trunk/include/ios:216:0,
                 from ../../buildtools/third_party/libc++/trunk/include/ostream:138,
                 from ../../buildtools/third_party/libc++/trunk/include/istream:163,
                 from ../../buildtools/third_party/libc++/trunk/include/random:1646,
                 from ../../buildtools/third_party/libc++/trunk/src/algorithm.cpp:11:
../../buildtools/third_party/libc++/trunk/include/__locale:39:11: fatal error: xlocale.h: No such file or directory
 # include <xlocale.h>
           ^~~~~~~~~~~
compilation terminated.
```
### Steps to reproduce
Just try to install vivaldi-ffmpeg-codecs.
## Technical details
```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.34, NixOS, 18.03.132021.c0c5571ec1a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03.132155.b50443b5c4a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```
there was the same thing in previous 18.03.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39590
