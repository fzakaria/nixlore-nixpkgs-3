From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightlocker: broken on second lock activation with systemd 243
Date: Tue, 01 Oct 2019 13:09:11 +0000
Message-ID: <69399.c537028273@nixpkgs.nixlore.dev>
In-Reply-To: <69399@nixpkgs.nixlore.dev>
References: <69399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69399#issuecomment-537028273
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before suspend it fails now to lock the screen:


```
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:37):         obj_path=/org/fre
edesktop/login1 interface=org.freedesktop.login1.Manager method=PrepareForSleep destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1364 (13:59:37):         systemd initiatin
g sleep

** (light-locker:20675): CRITICAL **: 13:59:37.020: gs_grab_grab_root: assertion 'GS_IS_GRAB (grab)' faile
d
[listener_active_changed_cb] ../src/gs-monitor.c:261 (13:59:37):         Unable to set manager active: 1
[gs_listener_set_active] ../src/gs-listener-dbus.c:344 (13:59:37):       Active-changed signal not handled
[gs_monitor_lock_screen] ../src/gs-monitor.c:71 (13:59:37):      Unable to lock the screen
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:37):         obj_path=/org/fre
edesktop/login1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:37):         obj_path=/org/fre
edesktop/login1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
```

After suspend I get the following (screen then also gets locked after a few seconds)

```
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:50):         obj_path=/org/freedesktop/login1 interface=org.freedesktop.login1.Manager method=PrepareForSleep destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1364 (13:59:50):         systemd initiating resume
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:50):         obj_path=/org/freedesktop/login1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:50):         obj_path=/org/freedesktop/UPower/devices/battery_BAT0 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:50):         obj_path=/org/freedesktop/UPower/devices/DisplayDevice interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:50):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:50):         obj_path=/org/freedesktop/UPower/devices/line_power_AC interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[gs_listener_send_switch_greeter] ../src/gs-listener-dbus.c:135 (13:59:51):      Send switch greeter
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:51):         obj_path=(null) interface=(null) method=(null) destination=:1.1124
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:51):         obj_path=/org/freedesktop/login1/user/_78 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:51):         obj_path=/org/freedesktop/login1/session/_325 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:52):         obj_path=/org/freedesktop/login1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:52):         obj_path=/org/freedesktop/login1/user/_78 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:52):         obj_path=/org/freedesktop/login1/seat/seat0 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1338 (13:59:52):         systemd notified ActiveSession 0
[listener_session_switched_cb] ../src/gs-monitor.c:243 (13:59:52):       Session switched: 0
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:52):         obj_path=/org/freedesktop/login1/session/_325 interface=org.freedesktop.login1.Session method=Lock destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1323 (13:59:52):         systemd requested session lock

** (light-locker:20675): CRITICAL **: 13:59:52.458: gs_grab_grab_root: assertion 'GS_IS_GRAB (grab)' failed
[listener_active_changed_cb] ../src/gs-monitor.c:261 (13:59:52):         Unable to set manager active: 1
[gs_listener_set_active] ../src/gs-listener-dbus.c:344 (13:59:52):       Active-changed signal not handled
[gs_monitor_lock_screen] ../src/gs-monitor.c:71 (13:59:52):      Unable to lock the screen
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:55):         obj_path=/org/freedesktop/login1/session/_325 interface=org.freedesktop.login1.Session method=Unlock destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1316 (13:59:55):         systemd requested session unlock
[gs_listener_set_active] ../src/gs-listener-dbus.c:336 (13:59:55):       Trying to set active state when already: inactive
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:56):         obj_path=/org/freedesktop/login1/session/c19 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (13:59:56):         obj_path=/org/freedesktop/login1/session/_325 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[xroot_filter] ../src/gs-listener-x11.c:120 (13:59:56):  ScreenSaver stopped
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:00:20):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:00:37):         obj_path=/org/freedesktop/login1/user/_78 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:00:50):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:01:20):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:01:26):         obj_path=/org/freedesktop/login1/user/_78 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:01:50):         obj_path=/org/freedesktop/UPower/devices/battery_BAT0 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:01:50):         obj_path=/org/freedesktop/UPower/devices/DisplayDevice interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:01:50):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:02:20):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:02:50):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:03:20):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:03:50):         obj_path=/org/freedesktop/UPower/devices/battery_BAT0 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:03:50):         obj_path=/org/freedesktop/UPower/devices/DisplayDevice interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:03:50):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:04:20):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:04:50):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:05:20):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:05:50):         obj_path=/org/freedesktop/UPower/devices/battery_BAT0 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:05:50):         obj_path=/org/freedesktop/UPower/devices/DisplayDevice interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:05:50):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:06:20):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:06:50):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:07:20):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:07:50):         obj_path=/org/freedesktop/UPower/devices/battery_BAT0 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:07:50):         obj_path=/org/freedesktop/UPower/devices/DisplayDevice interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
[listener_dbus_handle_system_message] ../src/gs-listener-dbus.c:1307 (14:07:50):         obj_path=/org/freedesktop/UPower/devices/battery_BAT1 interface=org.freedesktop.DBus.Properties method=PropertiesChanged destination=(null)
```

I started light-locker like this:

```
$ light-locker --lock-on-suspend --lock-on-lid --no-late-locking --debug
```
