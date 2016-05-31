From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pulseaudio service launches too soon, before X is available
Date: Tue, 31 May 2016 05:19:00 +0000
Message-ID: <15850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15850
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The pulseaudio service, with jack support enabled, launches too soon and has some errors. Simply restarting it after X is online causes those errors to go away. Note that I have this first fix applied (https://github.com/NixOS/nixpkgs/pull/15840) - without that jack support is entirely broken.
### Steps to reproduce

immediately after a clean boot,
```
[anders@gurney:~]
$ systemctl --user status pulseaudio | cat
● pulseaudio.service - PulseAudio Server
   Loaded: loaded (/nix/store/zcqqaw2w6p8n2pp4c7h4czx6ldia0qmj-unit-pulseaudio.service/pulseaudio.service; static; vendor preset: enabled)
   Active: active (running) since Mon 2016-05-30 22:12:24 PDT; 23s ago
 Main PID: 967 (pulseaudio)
   CGroup: /user.slice/user-1000.slice/user@1000.service/pulseaudio.service
           └─967 /nix/store/vijnj53rskw5ijcrlp0cngb8f9s6y1am-pulseaudio-8.0/bin/pulseaudio --daemonize=no

May 30 22:12:23 gurney systemd[963]: Starting PulseAudio Server...
May 30 22:12:24 gurney pulseaudio[967]: E: [pulseaudio] module-jackdbus-detect.c: Unable to contact D-Bus session bus: org.freedesktop.DBus.Error.Spawn.ExecFailed: /nix/store/hd1z4pmjadcf0kvpbs49x5p71s22yirx-dbus-1.10.8-lib/bin/dbus-launch terminated abnormally with the following error: Invalid MIT-MAGIC-COOKIE-1 keyAutolaunch error: X11 initialization failed.
May 30 22:12:24 gurney pulseaudio[967]: E: [pulseaudio] module.c: Failed to load module "module-jackdbus-detect" (argument: "channels=2"): initialization failed.
May 30 22:12:24 gurney pulseaudio[967]: E: [pulseaudio] main.c: Module load failed.
May 30 22:12:24 gurney pulseaudio[967]: W: [pulseaudio] server-lookup.c: Unable to contact D-Bus: org.freedesktop.DBus.Error.Spawn.ExecFailed: /nix/store/hd1z4pmjadcf0kvpbs49x5p71s22yirx-dbus-1.10.8-lib/bin/dbus-launch terminated abnormally with the following error: Invalid MIT-MAGIC-COOKIE-1 keyAutolaunch error: X11 initialization failed.
May 30 22:12:24 gurney pulseaudio[967]: W: [pulseaudio] main.c: Unable to contact D-Bus: org.freedesktop.DBus.Error.Spawn.ExecFailed: /nix/store/hd1z4pmjadcf0kvpbs49x5p71s22yirx-dbus-1.10.8-lib/bin/dbus-launch terminated abnormally with the following error: Invalid MIT-MAGIC-COOKIE-1 keyAutolaunch error: X11 initialization failed.
May 30 22:12:24 gurney systemd[963]: Started PulseAudio Server.
May 30 22:12:31 gurney pulseaudio[967]: E: [pulseaudio] ltdl-bind-now.c: Failed to open module module-x11-publish.so: module-x11-publish.so: cannot open shared object file: No such file or directory
May 30 22:12:31 gurney pulseaudio[967]: E: [pulseaudio] module.c: Failed to open module "module-x11-publish".
[anders@gurney:~]
$ systemctl --user restart pulseaudio
[anders@gurney:~]
$ systemctl --user status pulseaudio | cat
● pulseaudio.service - PulseAudio Server
   Loaded: loaded (/nix/store/zcqqaw2w6p8n2pp4c7h4czx6ldia0qmj-unit-pulseaudio.service/pulseaudio.service; static; vendor preset: enabled)
   Active: active (running) since Mon 2016-05-30 22:12:58 PDT; 1s ago
 Main PID: 1401 (pulseaudio)
   CGroup: /user.slice/user-1000.slice/user@1000.service/pulseaudio.service
           └─1401 /nix/store/vijnj53rskw5ijcrlp0cngb8f9s6y1am-pulseaudio-8.0/bin/pulseaudio --daemonize=no

May 30 22:12:58 gurney systemd[963]: Starting PulseAudio Server...
May 30 22:12:58 gurney systemd[963]: Started PulseAudio Server.
```
## Technical details

[anders@gurney:~]
$ nixos-version
16.09.git.e707090 (Flounder)
[anders@gurney:~]
$ nix-env --version
nix-env (Nix) 1.11.2
[anders@gurney:~]
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09.git.e707090M"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15850
