From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightlocker: broken on second lock activation with systemd 243
Date: Tue, 01 Oct 2019 13:19:36 +0000
Message-ID: <69399.c537032413@nixpkgs.nixlore.dev>
In-Reply-To: <69399@nixpkgs.nixlore.dev>
References: <69399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69399#issuecomment-537032413
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this pointer is apparently `NULL` already on startup and not correctly initialized.
 
```
[main] ../src/light-locker.c:188 (13:59:33):     lock after screensaver 5
[main] ../src/light-locker.c:189 (13:59:33):     late locking 0
[main] ../src/light-locker.c:190 (13:59:33):     lock on suspend 1
[main] ../src/light-locker.c:191 (13:59:33):     lock on lid 1
[main] ../src/light-locker.c:192 (13:59:33):     idle hint 1
[init_session_id] ../src/gs-listener-dbus.c:2027 (13:59:33):     Got session-id: /org/freedesktop/login1/s
ession/_325
[init_session_id] ../src/gs-listener-dbus.c:2037 (13:59:33):     Got sd-session-id: 25
[init_seat_path] ../src/gs-listener-dbus.c:2118 (13:59:33):      Got seat: /org/freedesktop/DisplayManager/Seat0

(light-locker:20675): GLib-GObject-CRITICAL **: 13:59:33.240: g_object_add_weak_pointer: assertion 'G_IS_OBJECT (object)' failed

(light-locker:20675): GLib-GObject-WARNING **: 13:59:33.240: invalid uninstantiatable type '(null)' in cast to 'GSGrab'
[gs_listener_delay_suspend] ../src/gs-listener-dbus.c:413 (13:59:33):    Delay suspend
[gs_listener_x11_acquire] ../src/gs-listener-x11.c:168 (13:59:33):       ScreenSaver Registered
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:33):         obj_path=/org/freedesktop/DBus interface=org.freedesktop.DBus method=NameAcquired destination=:1.1124
```
