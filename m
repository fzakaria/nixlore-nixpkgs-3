From: "bdimcheff" <bdimcheff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lightdm fails to lock screen due to ignored arguments to X
Date: Tue, 18 Nov 2014 17:05:40 +0000
Message-ID: <5038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5038
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to lock my screen using `dm-tool lock`, the following gets logged:

```
[+57853.68s] DEBUG: Seat: Locking
[+57853.68s] DEBUG: Seat: Creating greeter session
[+57853.68s] DEBUG: Seat: Setting XDG_SEAT=seat0
[+57853.68s] DEBUG: Seat: Creating display server of type x
[+57853.68s] DEBUG: Seat: Starting local X display
[+57853.68s] DEBUG: Using VT 8
[+57853.68s] DEBUG: DisplayServer x-1: Logging to /var/log/x-1.log
[+57853.68s] DEBUG: DisplayServer x-1: Writing X server authority to /run/root/:1
[+57853.68s] DEBUG: DisplayServer x-1: Launching X Server
[+57853.68s] DEBUG: Launching process 14622: /nix/store/s4cgf7g18c9ihhzg0gfafznk56q29wap-xserver-wrapper :1 -auth /run/root/:1 -nolisten tcp vt8 -novtswitch
[+57853.68s] DEBUG: DisplayServer x-1: Waiting for ready signal from X server :1
[+57853.69s] DEBUG: Process 14622 exited with return value 1
[+57853.69s] DEBUG: DisplayServer x-1: X server stopped
[+57853.69s] DEBUG: Releasing VT 8
[+57853.69s] DEBUG: DisplayServer x-1: Removing X server authority /run/root/:1
[+57853.69s] DEBUG: Seat: Display server stopped
[+57853.69s] DEBUG: Seat: Stopping session
[+57853.69s] DEBUG: Seat: Session stopped
[+57853.69s] DEBUG: Seat: Stopping display server, no sessions require it
```

Notice it's calling the xserver wrapper with `:1 -auth /run/root/:1 -nolisten tcp vt8 -novtswitch`, but the xserver wrapper already contains a bunch of arguments and doesn't accept the ones from the commandline:

``` bash
#! /bin/sh
export LD_LIBRARY_PATH="/nix/store/98bazl9c745c1q645y7l5nd9gpwg3zdd-libX11-1.6.2/lib:/nix/store/7x10isnwjc3zc2zx1bjss1i9ynw1idax-libXext-1.3.3/lib"
export PATH="/nix/store/mbq4nwsyjf3wpj00pxls75pikczizs16-coreutils-8.21/bin:/nix/store/0x2125kmj8b4mf9hzqpx39m0w8jjgy1i-findutils-4.4.2/bin:/nix/store/wy6rp99f93j720ara5j40gzf6vwprw78-gnugrep-2.14/bin:/nix/store/pq0kvrsqsr1kfxmyx82yv4nfj3hk7hr0-gnused-4.2.2/bin:/nix/store/gphg2ga8hn4pp8bbhg574ypdp7m1qqi5-systemd-212/bin:/nix/store/mbq4nwsyjf3wpj00pxls75pikczizs16-coreutils-8.21/sbin:/nix/store/0x2125kmj8b4mf9hzqpx39m0w8jjgy1i-findutils-4.4.2/sbin:/nix/store/wy6rp99f93j720ara5j40gzf6vwprw78-gnugrep-2.14/sbin:/nix/store/pq0kvrsqsr1kfxmyx82yv4nfj3hk7hr0-gnused-4.2.2/sbin:/nix/store/gphg2ga8hn4pp8bbhg574ypdp7m1qqi5-systemd-212/sbin"
export XKB_BINDIR="/nix/store/jahydi9l1bi9s3byk0xgdppipba8rgks-xkbcomp-1.2.4/bin"
export XORG_DRI_DRIVER_PATH="/run/opengl-driver/lib/dri"

exec /nix/store/rkwpx1fn0nwnnbbzwf4l8ap0sv3yzvwj-xorg-server-1.14.7/bin/X -ac -logverbose -verbose -terminate -logfile /var/log/X.0.log -config /nix/store/7b8sg5437zz89jd2xpw2wwd7klsanihm-xserver.conf :0 vt7 -xkbdir /nix/store/v1jcqalbh5ph20bd6ihjc8gck9i3pprs-xkeyboard-config-2.11/etc/X11/xkb -nolisten tcp
```

This causes the lockscreen greeter to be started on `:0`, but that's already in use by actual X.  Perhaps there's a better place to put the `xserverArgs` than here? https://github.com/NixOS/nixpkgs/blob/fabbf0c86ac8a6bdb3ceaa1ce4662aecc290cf1a/nixos/modules/services/x11/display-managers/lightdm.nix#L18

I'm happy to take a stab at fixing this, but I'm pretty new to the nix world so maybe there's something easy I'm missing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5038
