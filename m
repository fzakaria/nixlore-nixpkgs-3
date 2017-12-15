From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam fails to start (on 17.09)
Date: Fri, 15 Dec 2017 00:06:55 +0000
Message-ID: <32687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32687
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This may well be a user error on my part but suddenly steam fails to start on my system with the errors below. AFAICT no system configuration changes occurred between last successful run of steam and the one producing the errors.
I would appreciate any help on how to debug this further.

```
cp: cannot create regular file '/host/shared/.local/share/Steam/bootstrap.tar.xz': Permission denied
Running Steam on nixos 17.09.2241.f9390d652f9 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Pins potentially out-of-date, rebuilding...
mkdir: cannot create directory ‘/nix/store/m4q3f0r3rgd6f8qwxhfx31hzbwifkjs8-steam-fhs/steamrt/pinned_libs_32’: Read-only file system
mkdir: cannot create directory ‘/nix/store/m4q3f0r3rgd6f8qwxhfx31hzbwifkjs8-steam-fhs/steamrt/pinned_libs_64’: Read-only file system
/host/shared/.local/share/Steam/steam.sh: line 874: /steamrt/run.sh: No such file or directory
Error: You are missing the following 32-bit libraries, and Steam may not run:
libgobject-2.0.so.0
libglib-2.0.so.0
libgio-2.0.so.0
libgtk-x11-2.0.so.0
libpulse.so.0
libgdk_pixbuf-2.0.so.0
libva.so.1
libbz2.so.1.0
libz.so.1
libvdpau.so.1
libva.so.1
libva-x11.so.1
Error:
You are missing the following 32-bit libraries, and Steam may not run:
libgobject-2.0.so.0
libglib-2.0.so.0
libgio-2.0.so.0
libgtk-x11-2.0.so.0
libpulse.so.0
libgdk_pixbuf-2.0.so.0
libva.so.1
libbz2.so.1.0
libz.so.1
libvdpau.so.1
libva.so.1
libva-x11.so.1
Press enter to continue: 
Installing breakpad exception handler for appid(steam)/version(1513197415)
Installing breakpad exception handler for appid(steam)/version(1513197415)
Installing breakpad exception handler for appid(steam)/version(1513197415)
Failed to load steamui.so - dlerror(): libgobject-2.0.so.0: cannot open shared object file: No such file or directory
Installing breakpad exception handler for appid(steam)/version(1513197415)
Installing breakpad exception handler for appid(steam)/version(1513197415)
[2017-12-14 23:43:50] Startup - updater built Dec 12 2017 21:27:37
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2017-12-14 23:43:50] Checking for update on startup
[2017-12-14 23:43:50] Checking for available updates...
[2017-12-14 23:43:51] Download skipped: /client/steam_client_ubuntu12 version 1513197415, installed version 1513197415
[2017-12-14 23:43:51] Nothing to do
[2017-12-14 23:43:51] Verifying installation...
[2017-12-14 23:43:51] Performing checksum verification of executable files
[2017-12-14 23:43:52] Verification complete
[2017-12-14 23:43:54] Shutdown
```
### Steps to reproduce

```
$ steam
````

## Technical details

- system: `"x86_64-linux"`        
 - host os: `Linux 4.13.16, NixOS, 17.09.2241.f9390d652f9 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2356.cb751f9b1c3, unstable-18.03pre120540.b8f7027360"`
 - channels(pbogdan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32687
