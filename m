From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qgnomeplatform requires gsettings-desktop-schemas
Date: Fri, 06 Mar 2020 04:15:28 +0000
Message-ID: <81866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81866
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the last couple, I can now reproduce the issue again. I'm running NixOS off of [this branch](https://github.com/lovesegfault/nixpkgs/commits/nixpkgs-lovesegfault), which is just `nixos-unstable` with the previous too patches, that were still in staging`, applied.

With that branch I get the following when I try to launch zoom:
```
❯ zoom-us
ZoomLauncher started.
cmd line:
CreateReportChannel bp_server_fd=4
$HOME = /home/bemeurer
export SSB_HOME=/home/bemeurer/.zoom; export QSG_INFO=1; export LD_LIBRARY_PATH=/nix/store/ysp9ql4l038m13gd3wyn5gr66xg60lc7-zoom-us-3.5.361976.0301/share/zoom-us; export BREAKPAD_CLIENT_FD=3; /nix/store/ysp9ql4l038m13gd3wyn5gr66xg60lc7-zoom-us-3.5.361976.0301/share/zoom-us/zoom ""
zoom started.
Client: Breakpad is using Client-Server Mode! client fd = 3

(process:24790): GLib-GIO-ERROR **: 20:13:11.433: Settings schema 'org.gnome.desktop.wm.preferences' is not installed
ZoomLauncher: new dump generated from pid 24790, path: /home/bemeurer/.zoom/logs/39619221-5fab-460d-0e59b3a3-b25c461f.dmp
$HOME = /home/bemeurer
sh: line 1: 24790 Trace/breakpoint trap   (core dumped) /nix/store/ysp9ql4l038m13gd3wyn5gr66xg60lc7-zoom-us-3.5.361976.0301/share/zoom-us/zoom ""
success to create child process,status is 34048.
zoom exited normally.
Something went wrong while running zoom,exit code is 133.
ZoomLauncher exit.
```

Edit: See https://github.com/NixOS/nixpkgs/issues/81866#issuecomment-602851994 https://github.com/NixOS/nixpkgs/issues/81866#issuecomment-599676558

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81866
