From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tigervnc doesn't build on unstable
Date: Fri, 05 Jan 2018 13:41:14 +0000
Message-ID: <33463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33463
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The build of tigervnc stops with the following error:

      CC       glxscreens.lo
    glxscreens.c:46:26: fatal error: compositeext.h: No such file or directory
     #include "compositeext.h"
                              ^
    compilation terminated.

The offending file is https://github.com/XQuartz/xorg-server/blob/master/glx/glxscreens.c#L46 (which is not part of the tigervnc repository, but is nevertheless unpacked by the Nix build description under `unix/xserver`). Indeed, the file `compositeext.h` isn't contained in the directory in which `glxscreens.c` is located.

The build can be fixed be either of the following steps:

* Manually remove the import of `compositeext.h`. It doesn't appear to be needed (the build works, but I didn't do any testing).

* Manually copy `compositeext.h` from `unix/xserver/composite/` to `unix/xserver/glx/`. This workaround is obviously a hack and should instead be properly dealt with by setting appropriate include paths.

I don't have time to investigate further. From the little I know, this problem might have to be propagated upstream (to the maintainers of xorg).

### Steps to reproduce

Try to install tigervnc.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.7, NixOS, 18.03pre124015.f59a0f7f1a6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre124626.a1a3aeaa8f8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33463
