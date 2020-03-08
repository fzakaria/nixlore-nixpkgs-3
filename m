From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qgnomeplatform requires gsettings-desktop-schemas
Date: Sun, 08 Mar 2020 05:34:11 +0000
Message-ID: <81866.c596168958@nixpkgs.nixlore.dev>
In-Reply-To: <81866@nixpkgs.nixlore.dev>
References: <81866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81866#issuecomment-596168958
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I can confirm that this is an issue, but seems to only affect zoom.
```
❯ zoom-us
ZoomLauncher started.
cmd line:
CreateReportChannel bp_server_fd=4
$HOME = /home/bemeurer
export SSB_HOME=/home/bemeurer/.zoom; export QSG_INFO=1; export LD_LIBRARY_PATH=/nix/store/0isgrnbqfxm2315ljylp9i86m6n584zb-zoom-us-3.5.361976.0301/share/zoom-us; export BREAKPAD_CLIENT_FD=3; /nix/store/0isgrnbqfxm2315ljylp9i86m6n584zb-zoom-us-3.5.361976.0301/share/zoom-us/zoom ""
zoom started.
Client: Breakpad is using Client-Server Mode! client fd = 3

(process:14377): GLib-GIO-ERROR **: 21:32:14.611: No GSettings schemas are installed on the system
ZoomLauncher: new dump generated from pid 14377, path: /home/bemeurer/.zoom/logs/6086842b-5784-4b01-50abb6a0-075f0aa0.dmp
$HOME = /home/bemeurer
sh: line 1: 14377 Trace/breakpoint trap   (core dumped) /nix/store/0isgrnbqfxm2315ljylp9i86m6n584zb-zoom-us-3.5.361976.0301/share/zoom-us/zoom ""
success to create child process,status is 34048.
zoom exited normally.
Something went wrong while running zoom,exit code is 133.
ZoomLauncher exit.
```

cc. @jtojnar @worldofpeace
