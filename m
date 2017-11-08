From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam can't find 32-bit libraries
Date: Wed, 08 Nov 2017 07:35:35 +0000
Message-ID: <31384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31384
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have 32-bit stuff in `configuration.nix`:

```
hardware = {
  opengl.driSupport32Bit = true;
  pulseaudio.support32Bit = true;
};
```

When I try to run Steam, this happens:

![screenshot_2017-11-08_07-31-15](https://user-images.githubusercontent.com/1643293/32536552-d92dd3c6-c456-11e7-8908-8c81315501d1.png)

```
$ steam
cp: cannot create regular file '/home/chronos/.local/share/Steam/bootstrap.tar.xz': Permission denied
Running Steam on nixos 18.03.git.467b9b7 64-bit
STEAM_RUNTIME has been set by the user to: /steamrt
Pins potentially out-of-date, rebuilding...
mkdir: cannot create directory ‘/nix/store/dy0nrgdhzdfy44ss16scqw9kp2s3cdx4-steam-fhs/steamrt/pinned_libs_32’: Read-only file system
mkdir: cannot create directory ‘/nix/store/dy0nrgdhzdfy44ss16scqw9kp2s3cdx4-steam-fhs/steamrt/pinned_libs_64’: Read-only file system
/home/chronos/.local/share/Steam/steam.sh: line 874: /steamrt/run.sh: No such file or directory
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
Installing breakpad exception handler for appid(steam)/version(1510099762)
Installing breakpad exception handler for appid(steam)/version(1510099762)
Installing breakpad exception handler for appid(steam)/version(1510099762)
Failed to load steamui.so - dlerror(): libgobject-2.0.so.0: cannot open shared object file: No such file or directory
Installing breakpad exception handler for appid(steam)/version(1510099762)
Installing breakpad exception handler for appid(steam)/version(1510099762)
[2017-11-08 07:30:09] Startup - updater built Nov  7 2017 13:43:41
[2017-11-08 07:30:09] Opted in to client beta 'publicbeta' via beta file
You are in the 'publicbeta' client beta.
Looks like steam didn't shutdown cleanly, scheduling immediate update check
[2017-11-08 07:30:09] Checking for update on startup
[2017-11-08 07:30:09] Checking for available updates...
[2017-11-08 07:30:10] Download skipped by HTTP 304 Not Modified
[2017-11-08 07:30:10] Nothing to do
[2017-11-08 07:30:10] Verifying installation...
[2017-11-08 07:30:10] Performing checksum verification of executable files
[2017-11-08 07:30:11] Verification complete
```

## Technical details

* System: 18.03.git.467b9b7 (Impala)
* Nix version: 1.11.15
* Nixpkgs version: 467b9b7a930bc6de60023dbec1c8b914b882e2d9 (yesterday's master)
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31384
