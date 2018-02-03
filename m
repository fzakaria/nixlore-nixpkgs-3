From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate GNOME wayland support
Date: Sat, 03 Feb 2018 17:37:40 +0000
Message-ID: <32806.c362838351@nixpkgs.nixlore.dev>
In-Reply-To: <32806@nixpkgs.nixlore.dev>
References: <32806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32806#issuecomment-362838351
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, found few more errors:
```
Feb 03 17:06:44 nixos xsession[1076]: /nix/store/7fwbvijx41xc21n4n3ngz1slg1mqp73m-xrdb-1.1.0/bin/xrdb: Can't open display ''
```
Fixed it using
```patch
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -100,14 +100,6 @@
       # This is required by user units using the session bus.
       ${config.systemd.package}/bin/systemctl --user import-environment DISPLAY XAUTHORITY DBUS_SESSION_BUS_ADDRESS
 
-      # Load X defaults.
-      ${xorg.xrdb}/bin/xrdb -merge ${xresourcesXft}
-      if test -e ~/.Xresources; then
-          ${xorg.xrdb}/bin/xrdb -merge ~/.Xresources
-      elif test -e ~/.Xdefaults; then
-          ${xorg.xrdb}/bin/xrdb -merge ~/.Xdefaults
-      fi
-
```
Then the gsettings issue mentioned by @samdroid-apps:
```patch
--- a/pkgs/desktops/gnome-3/core/gnome-session/default.nix
+++ b/pkgs/desktops/gnome-3/core/gnome-session/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, pkgconfig, gnome3, glib, dbus_glib, json_glib, upower
+{ fetchurl, stdenv, substituteAll, pkgconfig, gnome3, glib, dbus_glib, json_glib, upower
 , libxslt, intltool, makeWrapper, systemd, xorg, epoxy }:
 
 stdenv.mkDerivation rec {
@@ -13,7 +13,14 @@
       epoxy
     ];
 
-  # FIXME: glib binaries shouldn't be in .dev!
+  patches = [
+    # FIXME: glib binaries shouldn't be in .dev!
+    (substituteAll {
+      src = ./fix-paths.patch;
+      gsettings = "${glib.dev}/bin/gsettings";
+    })
+  ];
+
   preFixup = ''
     for desktopFile in $(grep -rl "Exec=gnome-session" $out/share)
     do
@@ -21,7 +28,6 @@
       sed -i "s,^Exec=gnome-session,Exec=$out/bin/gnome-session," $desktopFile
     done
     wrapProgram "$out/bin/gnome-session" \
-      --prefix PATH : "${glib.dev}/bin" \
       --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
       --suffix XDG_DATA_DIRS : "$out/share:$GSETTINGS_SCHEMAS_PATH" \
       --suffix XDG_DATA_DIRS : "${gnome3.gnome_shell}/share" \
--- /dev/null
+++ b/pkgs/desktops/gnome-3/core/gnome-session/fix-paths.patch
@@ -0,0 +1,11 @@
+--- a/gnome-session/gnome-session.in
++++ b/gnome-session/gnome-session.in
+@@ -13,7 +13,7 @@
+   fi
+ fi
+ 
+-SETTING=$(gsettings get org.gnome.system.locale region)
++SETTING=$(@gsettings@ get org.gnome.system.locale region)
+ REGION=${SETTING#\'}
+ REGION=${REGION%\'}
+ 
```
Still does not work:

Log
```
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: trying to get updated username
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: PAM conversation returning 0: Success
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: state AUTHENTICATED
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: trying to get updated username
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: username is 'j'
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: old-username='j' new-username='j'
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: attempting to change state to AUTHORIZED
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: determining if authenticated user (password required:0) is authorized to session
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: state AUTHORIZED
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: attempting to change state to ACCREDITED
Feb 03 17:28:56 nixos gdm-password][1071]: forwarding GDM_X_SERVER_EXTRA_ARGS= -config /nix/store/zzs6id2ab942z59hdkmq4gwy13asix0g-xserver.conf -xkbdir /nix/store/xc57m1xhsr9r3adlz4znd2mswimd9ppi-xkeyboard-config-2.22/etc/X11/xkb -logfile /dev/null -nolisten tcp
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: Set PAM environment variable: 'GDM_X_SERVER_EXTRA_ARGS=-config /nix/store/zzs6id2ab942z59hdkmq4gwy13asix0g-xserver.conf -xkbdir /nix/store/xc57m1xhsr9r3adlz4znd2mswimd9ppi-xkeyboard-config-2.22/etc/X11/xkb -logfile /dev/null -nolisten tcp'
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: Set PAM environment variable: 'LOGNAME=j'
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: Set PAM environment variable: 'USER=j'
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: Set PAM environment variable: 'USERNAME=j'
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: Set PAM environment variable: 'HOME=/home/j'
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: Set PAM environment variable: 'SHELL=/run/current-system/sw/bin/bash'
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: Set PAM environment variable: 'PATH=/nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin'
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: state ACCREDITED
Feb 03 17:28:56 nixos gdm[766]: GdmSession: type wayland, program? no, seat seat0
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: session display mode set to new-vt
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_TYPE=wayland'
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: attempting to change state to ACCOUNT_DETAILS_SAVED
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: saving account details for user j
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: attempting to change state to SESSION_OPENED
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: Set PAM environment variable: 'XDG_VTNR=2'
Feb 03 17:28:56 nixos gdm-password][1071]: pam_unix(gdm-password:session): session opened for user j by (uid=0)
Feb 03 17:28:56 nixos systemd[1]: Started Session 4 of user j.
-- Subject: Unit session-4.scope has finished start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit session-4.scope has finished starting up.
-- 
-- The start-up result is done.
Feb 03 17:28:56 nixos systemd-logind[745]: New session 4 of user j.
-- Subject: A new session 4 has been created for user j
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- Documentation: https://www.freedesktop.org/wiki/Software/systemd/multiseat
-- 
-- A new session with the ID 4 has been created for the user j.
-- 
-- The leading process of the session is 1071.
Feb 03 17:28:56 nixos systemd-journald[480]: Suppressed 212 messages from /user.slice/user-132.slice
-- Subject: Messages from a service have been suppressed
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- Documentation: man:journald.conf(5)
-- 
-- A service has logged too many messages within a time period. Messages
-- from the service have been dropped.
-- 
-- Note that only messages from the service in question have been
-- dropped, other services' messages are unaffected.
-- 
-- The limits controlling when messages are dropped may be configured
-- with RateLimitIntervalSec= and RateLimitBurst= in
-- /etc/systemd/journald.conf. See journald.conf(5) for details.
Feb 03 17:28:56 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: gnome-session-binary[907]: DEBUG(+): GsmSystemd: received logind signal: SessionNew
Feb 03 17:28:56 nixos gnome-session-binary[907]: DEBUG(+): GsmSystemd: received logind signal: SessionNew
Feb 03 17:28:56 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: gnome-session-binary[907]: DEBUG(+): GsmSystemd: ignoring SessionNew signal
Feb 03 17:28:56 nixos gnome-session-binary[907]: DEBUG(+): GsmSystemd: ignoring SessionNew signal
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: state SESSION_OPENED
Feb 03 17:28:56 nixos gdm[766]: GdmSession: Emitting 'session-opened' signal
Feb 03 17:28:56 nixos gdm[766]: GdmManager: Will start session when ready
Feb 03 17:28:56 nixos gdm[766]: GdmManager: start or jump to session
Feb 03 17:28:56 nixos gdm[766]: GdmManager: migrated: 0
Feb 03 17:28:56 nixos gdm[766]: GdmSession: type wayland, program? no, seat seat0
Feb 03 17:28:56 nixos gdm[766]: GdmManager: session has its display server, reusing our server for another login screen
Feb 03 17:28:56 nixos gdm[766]: GdmSession: Creating D-Bus server for worker for session
Feb 03 17:28:56 nixos gdm[766]: GdmSession: D-Bus server for workers listening on unix:abstract=/tmp/dbus-toedvVqG
Feb 03 17:28:56 nixos gdm[766]: GdmSession: Creating D-Bus server for greeters and such
Feb 03 17:28:56 nixos gdm[766]: GdmSession: D-Bus server for greeters listening on unix:abstract=/tmp/dbus-0OLrAKDa
Feb 03 17:28:56 nixos gdm[766]: GdmSession: Setting display device: (null)
Feb 03 17:28:56 nixos gdm[766]: GdmDisplay: id: (null)
Feb 03 17:28:56 nixos gdm[766]: GdmDisplay: seat id: (null)
Feb 03 17:28:56 nixos gdm[766]: GdmDisplay: session class: greeter
Feb 03 17:28:56 nixos gdm[766]: GdmDisplay: initial: no
Feb 03 17:28:56 nixos gdm[766]: GdmDisplay: allow timed login: yes
Feb 03 17:28:56 nixos gdm[766]: GdmDisplay: local: yes
Feb 03 17:28:56 nixos gdm[766]: GdmDisplay: session class: user
Feb 03 17:28:56 nixos gdm[766]: GdmDisplay: seat id: seat0
Feb 03 17:28:56 nixos gdm[766]: GdmDisplay: session id: 4
Feb 03 17:28:56 nixos gdm[766]: GdmDisplayStore: Adding display /org/gnome/DisplayManager/Displays/19723344 to store
Feb 03 17:28:56 nixos gdm[766]: GdmSession: Stopping all conversations except for gdm-password
Feb 03 17:28:56 nixos gdm[766]: GdmSession: type wayland, program? no, seat seat0
Feb 03 17:28:56 nixos gdm[766]: GdmSession: getting session command for file 'gnome3.desktop'
Feb 03 17:28:56 nixos gdm[766]: GdmSession: getting session command for file 'gnome3.desktop'
Feb 03 17:28:56 nixos gdm[766]: GdmSession: getting session command for file 'gnome3.desktop'
Feb 03 17:28:56 nixos gdm[766]: GdmSession: checking if file 'gnome3.desktop' is wayland session: yes
Feb 03 17:28:56 nixos gdm[766]: GdmSession: Session (null) bypasses Xsession wrapper script
Feb 03 17:28:56 nixos gdm[766]: GdmSession: getting session command for file 'gnome3.desktop'
Feb 03 17:28:56 nixos gdm[766]: GdmSession: getting session command for file 'gnome3.desktop'
Feb 03 17:28:56 nixos gdm[766]: GdmSession: getting session command for file 'gnome3.desktop'
Feb 03 17:28:56 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (**) Option "fd" "20"
Feb 03 17:28:56 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) event2  - (II) Power Button: (II) device removed
Feb 03 17:28:56 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (**) Option "fd" "23"
Feb 03 17:28:56 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) event1  - (II) QEMU QEMU USB Tablet: (II) device removed
Feb 03 17:28:56 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (**) Option "fd" "24"
Feb 03 17:28:56 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) event0  - (II) AT Translated Set 2 keyboard: (II) device removed
Feb 03 17:28:56 nixos gdm[766]: GdmSession: getting session command for file 'gnome3.desktop'
Feb 03 17:28:56 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (**) Option "fd" "25"
Feb 03 17:28:56 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) event3  - (II) ImExPS/2 Generic Explorer Mouse: (II) device removed
Feb 03 17:28:56 nixos gdm[766]: GdmSession: getting desktop names for file 'gnome3.desktop'
Feb 03 17:28:56 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: gnome-session-binary[907]: DEBUG(+): emitting SessionIsActive
Feb 03 17:28:56 nixos gdm[766]: GdmSession: type wayland, program? no, seat seat0
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: Set PAM environment variable: 'LANG=en_US.UTF-8'
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: Set PAM environment variable: 'GDMSESSION=gnome3'
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_DESKTOP=gnome3'
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: Set PAM environment variable: 'DESKTOP_SESSION=gnome3'
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: Set PAM environment variable: 'GDM_LANG=en_US.UTF-8'
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: start program: /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-wayland-session "/nix/store/7ff5lvyhwggk303d35vjpi19dna14l5y-xsession "gnome3""
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: attempting to change state to SESSION_STARTED
Feb 03 17:28:56 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) systemd-logind: got pause for 13:65
Feb 03 17:28:56 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) systemd-logind: got pause for 13:64
Feb 03 17:28:56 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) systemd-logind: got pause for 13:67
Feb 03 17:28:56 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) systemd-logind: got pause for 226:0
Feb 03 17:28:56 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) systemd-logind: got pause for 13:66
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: opening user session with program '/nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-wayland-session'
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: jumping to VT 2
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: first setting graphics mode to prevent flicker
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: VT mode did not need to be fixed
Feb 03 17:28:56 nixos gdm-password][1071]: Trying script /etc/gdm/PostLogin
Feb 03 17:28:56 nixos gdm-password][1071]: script /etc/gdm/PostLogin not found; skipping
Feb 03 17:28:56 nixos gdm-password][1071]: Trying script /etc/gdm/PostLogin/Default
Feb 03 17:28:56 nixos gdm-password][1071]: script /etc/gdm/PostLogin/Default not found; skipping
Feb 03 17:28:56 nixos gdm-password][1071]: no script found
Feb 03 17:28:56 nixos gdm-password][1071]: Trying script /etc/gdm/PreSession
Feb 03 17:28:56 nixos gdm-password][1071]: script /etc/gdm/PreSession not found; skipping
Feb 03 17:28:56 nixos gdm-password][1071]: Trying script /etc/gdm/PreSession/Default
Feb 03 17:28:56 nixos gdm-password][1071]: script /etc/gdm/PreSession/Default not found; skipping
Feb 03 17:28:56 nixos gdm-password][1071]: no script found
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: session opened creating reply...
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSessionWorker: state SESSION_STARTED
Feb 03 17:28:56 nixos gdm-password][1071]: GdmSession worker: watching pid 1082
Feb 03 17:28:56 nixos gdm[766]: GdmSession: Emitting 'session-started' signal with pid '1082'
Feb 03 17:28:56 nixos gdm[766]: GdmManager: session started 1082
Feb 03 17:28:56 nixos gnome-session-binary[907]: DEBUG(+): emitting SessionIsActive
Feb 03 17:28:56 nixos gdm-wayland-session[1082]: Enabling debugging
Feb 03 17:28:56 nixos gdm-wayland-session[1082]: Running session message bus
Feb 03 17:28:56 nixos gdm-wayland-session[1082]: session message bus already running, not starting another one
Feb 03 17:28:56 nixos gdm-wayland-session[1082]: Running wayland session
Feb 03 17:28:56 nixos gdm[766]: GdmManager: trying to register new display
Feb 03 17:28:56 nixos gdm[766]: GdmSession: Setting display device: /dev/tty2
Feb 03 17:28:56 nixos gdm[766]: using ut_user j
Feb 03 17:28:56 nixos gdm[766]: Writing login record
Feb 03 17:28:56 nixos gdm[766]: using ut_type USER_PROCESS
Feb 03 17:28:56 nixos gdm[766]: using ut_tv time 1517678936
Feb 03 17:28:56 nixos gdm[766]: using ut_pid 1082
Feb 03 17:28:56 nixos gdm[766]: using ut_host /dev/tty2
Feb 03 17:28:56 nixos gdm[766]: using ut_line tty2
Feb 03 17:28:56 nixos gdm[766]: Writing wtmp session record to /var/log/wtmp
Feb 03 17:28:56 nixos gdm[766]: Adding or updating utmp record for login
Feb 03 17:28:56 nixos gdm[766]: GdmLocalDisplayFactory: display status changed: 2
Feb 03 17:28:57 nixos rtkit-daemon[940]: Successfully made thread 1109 of process 1109 (/nix/store/2vmhr1fnw7p2ac9wkb2gkrx2rnq70ywn-pulseaudio-11.0/bin/pulseaudio) owned by 'j' high priority at nice level -11.
Feb 03 17:28:57 nixos rtkit-daemon[940]: Supervising 1 threads of 1 processes of 1 users.
Feb 03 17:28:57 nixos systemd[855]: Starting Sound Service...
-- Subject: Unit UNIT has begun start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has begun starting up.
Feb 03 17:28:57 nixos pulseaudio[1109]: bind(): Address already in use
Feb 03 17:28:57 nixos pulseaudio[1109]: Failed to load module "module-native-protocol-unix" (argument: ""): initialization failed.
Feb 03 17:28:57 nixos pulseaudio[1109]: Module load failed.
Feb 03 17:28:57 nixos pulseaudio[1109]: Failed to initialize daemon.
Feb 03 17:28:57 nixos xsession[1085]: E: [pulseaudio] main.c: Daemon startup failed.
Feb 03 17:28:57 nixos rtkit-daemon[940]: Successfully made thread 1110 of process 1110 (/nix/store/2vmhr1fnw7p2ac9wkb2gkrx2rnq70ywn-pulseaudio-11.0/bin/pulseaudio) owned by 'j' high priority at nice level -11.
Feb 03 17:28:57 nixos rtkit-daemon[940]: Supervising 1 threads of 1 processes of 1 users.
Feb 03 17:28:57 nixos systemd[855]: Started Sound Service.
-- Subject: Unit UNIT has finished start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has finished starting up.
-- 
-- The start-up result is done.
Feb 03 17:28:57 nixos pulseaudio[1110]: E: [pulseaudio] ltdl-bind-now.c: Failed to open module module-x11-publish.so: module-x11-publish.so: cannot open shared object file: No such file or directory
Feb 03 17:28:57 nixos pulseaudio[1110]: E: [pulseaudio] module.c: Failed to open module "module-x11-publish".
Feb 03 17:28:57 nixos xsession[1085]: Failure: Module initialization failed
Feb 03 17:28:57 nixos gdm-launch-environment][800]: AccountsService: ActUserManager: sending user-changed signal for user j
Feb 03 17:28:57 nixos gdm-launch-environment][800]: AccountsService: ActUserManager: sent user-changed signal for user j
Feb 03 17:28:57 nixos gdm-launch-environment][800]: AccountsService: ActUserManager: updating user j
Feb 03 17:28:57 nixos gdm-password][1071]: AccountsService: ActUserManager: sending user-changed signal for user j
Feb 03 17:28:57 nixos gdm-password][1071]: AccountsService: ActUserManager: sent user-changed signal for user j
Feb 03 17:28:57 nixos gdm-password][1071]: AccountsService: ActUserManager: updating user j
Feb 03 17:28:57 nixos systemd[855]: Reached target Current graphical user session.
-- Subject: Unit UNIT has finished start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has finished starting up.
-- 
-- The start-up result is done.
Feb 03 17:28:57 nixos xsession[1085]: /nix/store/7ff5lvyhwggk303d35vjpi19dna14l5y-xsession: Window manager 'gnome3' not found.
Feb 03 17:28:57 nixos dbus-daemon[886]: Activating via systemd: service name='org.gtk.vfs.Daemon' unit='gvfs-daemon.service'
Feb 03 17:28:57 nixos systemd[855]: Starting Virtual filesystem service...
-- Subject: Unit UNIT has begun start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has begun starting up.
Feb 03 17:28:58 nixos dbus-daemon[886]: Successfully activated service 'org.gtk.vfs.Daemon'
Feb 03 17:28:58 nixos systemd[855]: Started Virtual filesystem service.
-- Subject: Unit UNIT has finished start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has finished starting up.
-- 
-- The start-up result is done.
Feb 03 17:28:58 nixos kernel: fuse init (API version 7.26)
Feb 03 17:28:58 nixos systemd[1]: Mounting FUSE Control File System...
-- Subject: Unit sys-fs-fuse-connections.mount has begun start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit sys-fs-fuse-connections.mount has begun starting up.
Feb 03 17:28:58 nixos systemd[1]: Mounted FUSE Control File System.
-- Subject: Unit sys-fs-fuse-connections.mount has finished start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit sys-fs-fuse-connections.mount has finished starting up.
-- 
-- The start-up result is done.
Feb 03 17:28:58 nixos gnome-session-binary[1119]: Entering running state
Feb 03 17:28:58 nixos gnome-session-f[1172]: Cannot open display: 
Feb 03 17:29:00 nixos systemd[855]: Stopping D-Bus User Message Bus...
-- Subject: Unit UNIT has begun shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has begun shutting down.
Feb 03 17:29:00 nixos gvfsd[1148]: A connection to the bus can't be made
Feb 03 17:29:00 nixos systemd[855]: Stopped D-Bus User Message Bus.
-- Subject: Unit UNIT has finished shutting down
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has finished shutting down.
Feb 03 17:29:00 nixos systemd[855]: Started D-Bus User Message Bus.
-- Subject: Unit UNIT has finished start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit UNIT has finished starting up.
-- 
-- The start-up result is done.
Feb 03 17:29:00 nixos gdm-password][1071]: GdmSessionWorker: child (pid:1082) done (status:0)
Feb 03 17:29:00 nixos gdm-password][1071]: GdmSessionWorker: uninitializing PAM
Feb 03 17:29:00 nixos gdm-password][1071]: pam_unix(gdm-password:session): session closed for user j
Feb 03 17:29:00 nixos gdm-password][1071]: GdmSessionWorker: jumping to VT 7
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) systemd-logind: got resume for 13:65
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) systemd-logind: got resume for 13:64
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) systemd-logind: got resume for 13:67
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) systemd-logind: got resume for 226:0
Feb 03 17:29:00 nixos gdm-password][1071]: GdmSessionWorker: state NONE
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: gnome-session-binary[907]: DEBUG(+): emitting SessionIsActive
Feb 03 17:29:00 nixos gdm-password][1071]: Trying script /etc/gdm/PostSession
Feb 03 17:29:00 nixos gdm-password][1071]: script /etc/gdm/PostSession not found; skipping
Feb 03 17:29:00 nixos gdm-password][1071]: Trying script /etc/gdm/PostSession/Default
Feb 03 17:29:00 nixos gdm-password][1071]: script /etc/gdm/PostSession/Default not found; skipping
Feb 03 17:29:00 nixos gdm-password][1071]: no script found
Feb 03 17:29:00 nixos gdm[766]: GdmSession: Emitting 'session-exited' signal with exit code '0'
Feb 03 17:29:00 nixos gdm[766]: GdmManager: session exited with status 0
Feb 03 17:29:00 nixos gdm[766]: Writing logout record
Feb 03 17:29:00 nixos gdm[766]: using ut_type DEAD_PROCESS
Feb 03 17:29:00 nixos gdm[766]: using ut_tv time 1517678940
Feb 03 17:29:00 nixos gdm[766]: using ut_pid 1082
Feb 03 17:29:00 nixos gdm[766]: using ut_host /dev/tty2
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (**) Option "Device" "/dev/input/event1"
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) event1  - (II) QEMU QEMU USB Tablet: (II) is tagged by udev as: Mouse
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) event1  - (II) QEMU QEMU USB Tablet: (II) device is a pointer
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (**) Option "Device" "/dev/input/event0"
Feb 03 17:29:00 nixos gdm[766]: using ut_line tty2
Feb 03 17:29:00 nixos systemd-logind[745]: Removed session 4.
-- Subject: Session 4 has been terminated
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- Documentation: https://www.freedesktop.org/wiki/Software/systemd/multiseat
-- 
-- A session with the ID 4 has been terminated.
Feb 03 17:29:00 nixos gdm[766]: Writing wtmp logout record to /var/log/wtmp
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: gnome-session-binary[907]: DEBUG(+): GsmSystemd: received logind signal: SessionRemoved
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: gnome-session-binary[907]: DEBUG(+): GsmSystemd: ignoring SessionRemoved signal
Feb 03 17:29:00 nixos gnome-session-binary[907]: DEBUG(+): emitting SessionIsActive
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) event0  - (II) AT Translated Set 2 keyboard: (II) is tagged by udev as: Keyboard
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) event0  - (II) AT Translated Set 2 keyboard: (II) device is a keyboard
Feb 03 17:29:00 nixos gdm[766]: Adding or updating utmp record for logout
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (**) Option "Device" "/dev/input/event3"
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) event3  - (II) ImExPS/2 Generic Explorer Mouse: (II) is tagged by udev as: Mouse
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) event3  - (II) ImExPS/2 Generic Explorer Mouse: (II) device is a pointer
Feb 03 17:29:00 nixos gdm[766]: GdmDisplay: unmanage display
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) systemd-logind: got resume for 13:66
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (**) Option "Device" "/dev/input/event2"
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) event2  - (II) Power Button: (II) is tagged by udev as: Keyboard
Feb 03 17:29:00 nixos /nix/store/bspzn6ad2651c7q8nc8n0w762mlkwznf-gdm-3.26.2.1/libexec/gdm-x-session[888]: (II) event2  - (II) Power Button: (II) device is a keyboard
Feb 03 17:29:00 nixos gdm[766]: GdmLocalDisplayFactory: display status changed: 0
Feb 03 17:29:00 nixos gdm[766]: GdmLocalDisplayFactory: display status changed: 3
Feb 03 17:29:00 nixos gdm[766]: GdmDisplayStore: Unreffing display: 0x12cf450
Feb 03 17:29:00 nixos gdm[766]: GdmDisplay: finish display
Feb 03 17:29:00 nixos gdm[766]: GdmSession: Closing session
Feb 03 17:29:00 nixos gdm[766]: GdmSession: Stopping all conversations
Feb 03 17:29:00 nixos gdm[766]: GdmSessionWorkerJob: Stopping job pid:1071
Feb 03 17:29:00 nixos gdm[766]: GdmCommon: sending signal 15 to process 1071
Feb 03 17:29:00 nixos gdm[766]: GdmSessionWorkerJob: Waiting on process 1071
Feb 03 17:29:00 nixos gnome-session-binary[907]: DEBUG(+): GsmSystemd: received logind signal: SessionRemoved
Feb 03 17:29:00 nixos gnome-session-binary[907]: DEBUG(+): GsmSystemd: ignoring SessionRemoved signal
Feb 03 17:29:00 nixos .gsd-color-wrap[972]: unable to get EDID for xrandr-Virtual-1: unable to get EDID for output
Feb 03 17:29:00 nixos gdm[766]: GdmCommon: process (pid:1071) done (status:0)
Feb 03 17:29:00 nixos gdm[766]: GdmSessionWorkerJob: SessionWorkerJob died
Feb 03 17:29:00 nixos gdm[766]: GdmManager: trying to open new session
Feb 03 17:29:00 nixos gdm[766]: GdmDBusServer: new connection 0x12cfb80
Feb 03 17:29:00 nixos gdm[766]: GdmSession: Handling new connection from outside
Feb 03 17:29:00 nixos gdm[766]: GdmManager: client connected
Feb 03 17:29:00 nixos gdm-launch-environment][800]: AccountsService: ActUserManager: sending user-changed signal for user j
Feb 03 17:29:00 nixos gdm-launch-environment][800]: AccountsService: ActUserManager: sent user-changed signal for user j
Feb 03 17:29:00 nixos gdm-launch-environment][800]: AccountsService: ActUserManager: updating user j
```
