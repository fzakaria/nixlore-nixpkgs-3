From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paraview-5.4.1 OpenGL version problem
Date: Sat, 30 Jun 2018 10:37:15 +0000
Message-ID: <42812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42812
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
ERROR: In /build/source/VTK/Rendering/OpenGL2/vtkOpenGLRenderWindow.cxx, line 831
vtkXOpenGLRenderWindow (0x295a0f0): GL version 2.1 with the gpu_shader4 extension is not supported by your graphics driver but is required for the new OpenGL rendering backend. Please update your OpenGL driver. If you are using Mesa please make sure you have version 10.6.5 or later and make sure your driver in Mesa supports OpenGL 3.2.

ERROR: In /build/source/VTK/Rendering/OpenGL2/vtkXOpenGLRenderWindow.cxx, line 816
vtkXOpenGLRenderWindow (0x295a0f0): failed to create offscreen window

ERROR: In /build/source/VTK/Rendering/OpenGL2/vtkOpenGLRenderWindow.cxx, line 819
vtkXOpenGLRenderWindow (0x295a0f0): GLEW could not be initialized.
```

### Steps to reproduce

Start paraview.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.14, NixOS, 18.09pre142796.4b649a99d84 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre142796.4b649a99d84"`
 - channels(turion): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

I'm running xmonad, if that matters at all.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42812
