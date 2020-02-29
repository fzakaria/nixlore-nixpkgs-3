From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to load module "canberra-gtk-module"
Date: Sat, 29 Feb 2020 15:22:01 +0000
Message-ID: <81374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81374
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I'm using `nixpkgs` in Ubuntu 19.10 and I get this error when installing and running Calibre:
```
Gtk-Message: 12:13:48.872: Failed to load module "canberra-gtk-module"
Gtk-Message: 12:13:48.873: Failed to load module "canberra-gtk-module"
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
qt.glx: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
Could not initialize GLX
Aborted (core dumped)
```
**To Reproduce**

1. Install the program: `nix-env -i calibre`
2. Run the program: `calibre`

**Expected behavior**

The Calibre program opens normally.

**Metadata**

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-40-generic, Ubuntu, 19.10 (Eoan Ermine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(gvolpe): `"nixpkgs-20.09pre214374.1fe82110feb"`
 - nixpkgs: `/home/gvolpe/.nix-defexpr/channels/nixpkgs`
```
Probably related to this issue: https://github.com/NixOS/nixpkgs/issues/24006

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81374
