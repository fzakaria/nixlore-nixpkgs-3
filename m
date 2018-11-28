From: "eskimor" <eskimor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scilab-bin plot() function fails with Java Exception
Date: Wed, 28 Nov 2018 11:13:36 +0000
Message-ID: <51173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51173
X-GitHub-Login: eskimor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The plot function does not plot anything, instead only the following text is rendered:
```
Graphic window number 0
```
In the terminal an exception stacktrace is shown with the following error:
```
Caused by: javax.media.opengl.GLException: Profile GL_DEFAULT is not available on X11GraphicsDevice[type .x11, connection :0, unitID 0, handle 0x0, owner false, ResourceToolkitLock[obj 0x5a86a3e7, isOwner false, <1ea2410, 17e764d6>[count 0, qsz 0, owner <NULL>]]], but: []
 ```
So it seems to have something to do with opengl. We were able to reproduce this issue on two different machines on both Intel graphic and Nvidia.

### Steps to reproduce

Install scilab with
```
nix-env -i scilab-bin
```
Run it:
```
scilab-6
```
Run plot function in scilab:
```
plot([1,2,3])
```
See graphics window, but without any graphic.

## Technical details

We tried both on nixos-18.09 and nixos-unstable.

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.14, NixOS, 18.09.git.0919505 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.1023.06fb0253afa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51173
