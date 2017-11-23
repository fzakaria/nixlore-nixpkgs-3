From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wine crashes on opengl/direct3d apps when using proprietary nvidia driver
Date: Thu, 23 Nov 2017 21:20:52 +0000
Message-ID: <31989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31989
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

May be related: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=766028 (same symptom: crashes on opengl/direct3d apps, but does not crash when using strace).

### Steps to reproduce

My `configuration.nix`: https://pastebin.com/raw/KwrG7C9K

```bash
nix-shell -p wine wget
# I've using Win32 version of glxgears as sample app
wget http://www2.cs.uidaho.edu/~jeffery/win32/wglgears.exe
wine wglgears.exe
```

Then the window "The program wglgears.exe has encountered a serious problem and needs to close" appears. Program Error Details: https://pastebin.com/raw/5LUiviA6.

### Does not reproduce on

- `strace wine wglgears.exe`
- `gdb --batch wine -ex 'run wglgears.exe'`
- `wine wglgears.exe` using nouveau driver
- `wine wglgears.exe` with intel video driver (another machine)
- running gvim using wine
- native `glxgears`

## Technical details
Output of `nix-shell -p nix-info --run "nix-info -m"`:
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 18.03pre120540.b8f7027360 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre120540.b8f7027360"`
 - channels(alice): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31989
