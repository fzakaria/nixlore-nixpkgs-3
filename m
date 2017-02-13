From: "nihilx7e3" <nihilx7e3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox cannot access OpenGL with Nvidia Drivers as Normal User
Date: Mon, 13 Feb 2017 21:19:38 +0000
Message-ID: <22760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22760
X-GitHub-Login: nihilx7e3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Exactly as it says in the title. VirtualBox cannot access OpenGL with Nvidia Drivers as Normal User, Which Prevents {2,3}D Acceleration From Working.

`LIBGL_DEBUG=verbose VirtualBox   `
`libGL: screen 0 does not appear to be DRI2 capable`
`libGL: OpenDriver: trying /run/opengl-driver/lib/dri/tls/swrast_dri.so`
`libGL: OpenDriver: trying /run/opengl-driver/lib/dri/swrast_dri.so`
`libGL: dlopen /run/opengl-driver/lib/dri/swrast_dri.so failed (/run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory)`
`libGL error: unable to load driver: swrast_dri.so`
`libGL error: failed to load driver: swrast`

Every other opengl program on the system works fine (Ironically enough, even VBoxOGLTest, which VirtualBox itself uses to test for OpenGL support, works fine.) , glxinfo reports the right values, etc; So I am certain the issue is isolated to VirtualBox. 

This does not happen when executing the real, non setuid-wrapper, VirtualBox executable, which obviously requires root. When launched this way, it exhibits normal behavior. However, obviously launching a program as root is not an acceptable workaround.

### Steps to reproduce

1. Execute VirtualBox as non-root user, either from terminal or desktop file.

## Technical details

* System: 17.03pre100821.6651c72 (Gorilla)
* Nix version: 1.11.6
* Nixpkgs version: 17.03pre100821.6651c72

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22760
