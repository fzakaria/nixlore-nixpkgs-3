From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome session randomly crashes on unlock
Date: Fri, 18 Oct 2019 00:25:05 +0000
Message-ID: <71305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71305
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I upgraded to 19.09 I installed gnome. and it seems to randomly crash when unlocking the desktop. Not really sure whats causing it, according to logs pasystray?

A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Run 19.09 gnome and wayland.
2. ...
3. ...

**Expected behavior**
Just unlock my pc without it crashing

**Screenshots**
1 ✗ mog@ford:~ $ journalctl -f -n 400
-- Logs begin at Fri 2019-10-11 01:34:26 EDT. --
Oct 17 20:15:29 ford PackageKit[12376]: daemon start
Oct 17 20:15:29 ford .gnome-shell-wr[12328]: Failed to load background 'file:///run/gdm': Error opening file /run/gdm: Is a directory
Oct 17 20:15:29 ford dbus-daemon[1098]: [system] Successfully activated service 'org.freedesktop.PackageKit'
Oct 17 20:15:29 ford systemd[1]: Started PackageKit Daemon.
Oct 17 20:15:29 ford dbus-daemon[12311]: [session uid=132 pid=12311] Activating service name='ca.desrt.dconf' requested by ':1.7' (uid=132 pid=12328 comm="/nix/store/411qkdh2h8qgq0cz26ih4hmdrdq104v8-gnome-" label="kernel")
Oct 17 20:15:29 ford dbus-daemon[1098]: [system] Successfully activated service 'org.freedesktop.GeoClue2'
Oct 17 20:15:29 ford systemd[1]: Started Location Lookup Service.
Oct 17 20:15:29 ford dbus-daemon[12311]: [session uid=132 pid=12311] Successfully activated service 'ca.desrt.dconf'
Oct 17 20:15:29 ford rtkit-daemon[1383]: Supervising 1 threads of 1 processes of 2 users.
Oct 17 20:15:29 ford rtkit-daemon[1383]: Successfully made thread 12416 of process 12374 (/nix/store/mqs7gqngka73lf5rh1jyhisgy737d3yq-pulseaudio-12.2/bin/pulseaudio) owned by '132' RT at priority 5.
Oct 17 20:15:29 ford rtkit-daemon[1383]: Supervising 2 threads of 1 processes of 2 users.
Oct 17 20:15:29 ford rtkit-daemon[1383]: Supervising 2 threads of 1 processes of 2 users.
Oct 17 20:15:29 ford rtkit-daemon[1383]: Successfully made thread 12422 of process 12374 (/nix/store/mqs7gqngka73lf5rh1jyhisgy737d3yq-pulseaudio-12.2/bin/pulseaudio) owned by '132' RT at priority 5.
Oct 17 20:15:29 ford rtkit-daemon[1383]: Supervising 3 threads of 1 processes of 2 users.
Oct 17 20:15:29 ford systemd[12303]: Started Sound Service.
Oct 17 20:15:29 ford dbus-daemon[1098]: [system] Activating via systemd: service name='org.freedesktop.hostname1' unit='dbus-org.freedesktop.hostname1.service' requested by ':1.1109' (uid=132 pid=12434 comm="/nix/store/vlpzrk9smxlb5j2ywhrdks8349qfnvcm-gnome-" label="kernel")
Oct 17 20:15:29 ford systemd[1]: Starting Hostname Service...
Oct 17 20:15:29 ford .gnome-shell-wr[12328]: Error looking up permission: GDBus.Error:org.freedesktop.portal.Error.NotFound: No entry for geolocation
Oct 17 20:15:29 ford org.gnome.Shell.desktop[12328]: The XKEYBOARD keymap compiler (xkbcomp) reports:
Oct 17 20:15:29 ford org.gnome.Shell.desktop[12328]: > Warning:          Unsupported maximum keycode 569, clipping.
Oct 17 20:15:29 ford org.gnome.Shell.desktop[12328]: >                   X11 cannot support keycodes above 255.
Oct 17 20:15:29 ford org.gnome.Shell.desktop[12328]: > Warning:          Unsupported high keycode 372 for name <I372> ignored
Oct 17 20:15:29 ford org.gnome.Shell.desktop[12328]: >                   X11 cannot support keycodes above 255.
Oct 17 20:15:29 ford org.gnome.Shell.desktop[12328]: >                   This warning only shows for the first high keycode.
Oct 17 20:15:29 ford org.gnome.Shell.desktop[12328]: > Internal error:   Could not resolve keysym XF86MonBrightnessCycle
Oct 17 20:15:29 ford org.gnome.Shell.desktop[12328]: > Internal error:   Could not resolve keysym XF86RotationLockToggle
Oct 17 20:15:29 ford org.gnome.Shell.desktop[12328]: Errors from xkbcomp are not fatal to the X server
Oct 17 20:15:29 ford .gnome-shell-wr[12328]: JS WARNING: [resource:///org/gnome/shell/ui/windowManager.js 1644]: reference to undefined property "MetaWindowXwayland"
Oct 17 20:15:29 ford dbus-daemon[1098]: [system] Successfully activated service 'org.freedesktop.hostname1'
Oct 17 20:15:29 ford systemd[1]: Started Hostname Service.
Oct 17 20:15:29 ford gnome-session-binary[12319]: Entering running state
Oct 17 20:15:35 ford syncthing[18217]: [JHQG2] INFO: Connection to 6O2G5DL-SGDAXIK-4TBDGGK-SQ4KI4W-BXMGJKF-RNGJMKP-K6LGSSL-G6DT3AG at 192.168.3.137:22000-192.168.3.1:58924/tcp-server/TLS1.2-TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384 closed: reading length: read tcp 192.168.3.137:22000->192.168.3.1:58924: read: connection reset by peer
Oct 17 20:15:36 ford gdm-password][12471]: gkr-pam: unable to locate daemon control file
Oct 17 20:15:36 ford gdm-password][12471]: pam_unix(gdm-password:session): session opened for user mog by (uid=0)
Oct 17 20:15:36 ford systemd-logind[1289]: New session 5 of user mog.
Oct 17 20:15:36 ford systemd[1]: Started Session 5 of user mog.
Oct 17 20:15:37 ford rtkit-daemon[1383]: Supervising 3 threads of 1 processes of 2 users.
Oct 17 20:15:37 ford rtkit-daemon[1383]: Successfully made thread 12515 of process 12302 (/nix/store/mqs7gqngka73lf5rh1jyhisgy737d3yq-pulseaudio-12.2/bin/pulseaudio) owned by '1000' RT at priority 5.
Oct 17 20:15:37 ford rtkit-daemon[1383]: Supervising 4 threads of 2 processes of 2 users.
Oct 17 20:15:37 ford rtkit-daemon[1383]: Supervising 4 threads of 2 processes of 2 users.
Oct 17 20:15:37 ford rtkit-daemon[1383]: Successfully made thread 12516 of process 12302 (/nix/store/mqs7gqngka73lf5rh1jyhisgy737d3yq-pulseaudio-12.2/bin/pulseaudio) owned by '1000' RT at priority 5.
Oct 17 20:15:37 ford rtkit-daemon[1383]: Supervising 5 threads of 2 processes of 2 users.
Oct 17 20:15:37 ford gnome-keyring-pkcs11.desktop[12521]: SSH_AUTH_SOCK=/run/user/1000/keyring/ssh
Oct 17 20:15:37 ford gnome-keyring-ssh.desktop[12519]: SSH_AUTH_SOCK=/run/user/1000/keyring/ssh
Oct 17 20:15:37 ford .gnome-shell-wr[12528]: Failed to find schema: org.gnome.settings-daemon.plugins.xsettings
Oct 17 20:15:37 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-78ms)
Oct 17 20:15:37 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-17ms)
Oct 17 20:15:37 ford org.gnome.Shell.desktop[12528]: The XKEYBOARD keymap compiler (xkbcomp) reports:
Oct 17 20:15:37 ford org.gnome.Shell.desktop[12528]: > Warning:          Unsupported high keycode 372 for name <I372> ignored
Oct 17 20:15:37 ford org.gnome.Shell.desktop[12528]: >                   X11 cannot support keycodes above 255.
Oct 17 20:15:37 ford org.gnome.Shell.desktop[12528]: >                   This warning only shows for the first high keycode.
Oct 17 20:15:37 ford org.gnome.Shell.desktop[12528]: > Internal error:   Could not resolve keysym XF86MonBrightnessCycle
Oct 17 20:15:37 ford org.gnome.Shell.desktop[12528]: > Internal error:   Could not resolve keysym XF86RotationLockToggle
Oct 17 20:15:37 ford org.gnome.Shell.desktop[12528]: Errors from xkbcomp are not fatal to the X server
Oct 17 20:15:37 ford at-spi-bus-launcher[2165]: dbus-daemon[2170]: Activating service name='org.a11y.atspi.Registry' requested by ':1.227' (uid=1000 pid=12528 comm="/nix/store/411qkdh2h8qgq0cz26ih4hmdrdq104v8-gnome-" label="kernel")
Oct 17 20:15:37 ford at-spi-bus-launcher[2165]: dbus-daemon[2170]: Successfully activated service 'org.a11y.atspi.Registry'
Oct 17 20:15:37 ford at-spi-bus-launcher[2165]: SpiRegistry daemon is running with well-known name - org.a11y.atspi.Registry
Oct 17 20:15:38 ford .gnome-shell-wr[12528]: Failed to launch ibus-daemon: Failed to execute child process “ibus-daemon” (No such file or directory)
Oct 17 20:15:38 ford .gnome-shell-wr[12528]: g_dir_open_with_errno: assertion 'path != NULL' failed
Oct 17 20:15:38 ford .gnome-shell-wr[12528]: g_filename_to_utf8: assertion 'opsysstring != NULL' failed
Oct 17 20:15:38 ford .gnome-shell-wr[12528]: g_dir_open_with_errno: assertion 'path != NULL' failed
Oct 17 20:15:38 ford .gnome-shell-wr[12528]: g_filename_to_utf8: assertion 'opsysstring != NULL' failed
Oct 17 20:15:38 ford polkitd[1157]: Registered Authentication Agent for unix-session:5 (system bus name :1.1124 [/nix/store/411qkdh2h8qgq0cz26ih4hmdrdq104v8-gnome-shell-3.32.2/bin/gnome-shell], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
Oct 17 20:15:38 ford .gnome-shell-wr[12528]: No permission to trigger offline updates: Polkit.Error: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: Action org.freedesktop.packagekit.trigger-offline-update is not registered
Oct 17 20:15:38 ford kernel: rfkill: input handler disabled
Oct 17 20:15:38 ford .gsd-media-keys[12572]: g_variant_get_va: assertion 'value != NULL' failed
Oct 17 20:15:38 ford .gsd-media-keys[12572]: g_variant_unref: assertion 'value != NULL' failed
Oct 17 20:15:38 ford cupsd[1276]: REQUEST localhost - - "POST / HTTP/1.1" 200 359 Create-Printer-Subscriptions successful-ok
Oct 17 20:15:39 ford .gnome-shell-wr[12528]: Some code accessed the property 'PopupServiceItem' on the module 'popupServiceItem'. That property was defined with 'let' or 'const' inside the module. This was previously supported, but is not correct according to the ES6 standard. Any symbols to be exported from a module must be defined with 'var'. The property access will work as previously for the time being, but please fix your code anyway.
Oct 17 20:15:39 ford .gnome-shell-wr[12528]: WARNING: addSignalMethods is replacing existing [object prototype of GType:Gjs_PomodoroTextIndicator jsobj@0x7fe12d427c10] connect method
Oct 17 20:15:39 ford .gnome-shell-wr[12528]: WARNING: addSignalMethods is replacing existing [object prototype of GType:Gjs_PomodoroTextIndicator jsobj@0x7fe12d427c10] disconnect method
Oct 17 20:15:39 ford .gnome-shell-wr[12528]: WARNING: addSignalMethods is replacing existing [object prototype of GType:Gjs_PomodoroTextIndicator jsobj@0x7fe12d427c10] emit method
Oct 17 20:15:39 ford .gnome-shell-wr[12528]: WARNING: addSignalMethods is replacing existing [object prototype of GType:Gjs_PomodoroIconIndicator jsobj@0x7fe12d43b610] connect method
Oct 17 20:15:39 ford .gnome-shell-wr[12528]: WARNING: addSignalMethods is replacing existing [object prototype of GType:Gjs_PomodoroIconIndicator jsobj@0x7fe12d43b610] disconnect method
Oct 17 20:15:39 ford .gnome-shell-wr[12528]: WARNING: addSignalMethods is replacing existing [object prototype of GType:Gjs_PomodoroIconIndicator jsobj@0x7fe12d43b610] emit method
Oct 17 20:15:39 ford .gnome-shell-wr[12528]: Extension "pomodoro@arun.codito.in" had error: Schema org.gnome.pomodoro.preferences could not be found for extension pomodoro@arun.codito.in. Please check your installation.
Oct 17 20:15:39 ford .gnome-shell-wr[12528]: Error looking up permission: GDBus.Error:org.freedesktop.portal.Error.NotFound: No entry for geolocation
Oct 17 20:15:39 ford syncthing[18217]: [JHQG2] INFO: Established secure connection to 6O2G5DL-SGDAXIK-4TBDGGK-SQ4KI4W-BXMGJKF-RNGJMKP-K6LGSSL-G6DT3AG at 192.168.3.137:22000-192.168.3.1:59354/tcp-server/TLS1.2-TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384
Oct 17 20:15:39 ford syncthing[18217]: [JHQG2] INFO: Device 6O2G5DL-SGDAXIK-4TBDGGK-SQ4KI4W-BXMGJKF-RNGJMKP-K6LGSSL-G6DT3AG client is "syncthing v0.14.44" named "marvin" at 192.168.3.137:22000-192.168.3.1:59354/tcp-server/TLS1.2-TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-1672ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-1612ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-1586ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-1287ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-1227ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-1215ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-1162ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-1115ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-1062ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-1022ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-1011ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-971ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-918ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-878ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-831ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-771ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-732ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-678ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-625ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-585ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-538ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-485ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-446ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-405ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-365ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-325ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-272ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-232ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-193ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-146ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-100ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-61ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: libinput error: client bug: timer event8 trackpoint: offset negative (-21ms)
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: The XKEYBOARD keymap compiler (xkbcomp) reports:
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: > Warning:          Unsupported maximum keycode 569, clipping.
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: >                   X11 cannot support keycodes above 255.
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: > Warning:          Unsupported high keycode 372 for name <I372> ignored
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: >                   X11 cannot support keycodes above 255.
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: >                   This warning only shows for the first high keycode.
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: > Internal error:   Could not resolve keysym XF86MonBrightnessCycle
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: > Internal error:   Could not resolve keysym XF86RotationLockToggle
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: > Error:            Key <CAPS> added to map for multiple modifiers
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: >                   Using Control, ignoring Lock.
Oct 17 20:15:39 ford org.gnome.Shell.desktop[12528]: Errors from xkbcomp are not fatal to the X server
Oct 17 20:15:39 ford dbus-daemon[2033]: [session uid=1000 pid=2033] Activating via systemd: service name='org.freedesktop.Tracker1' unit='tracker-store.service' requested by ':1.1360' (uid=1000 pid=12683 comm="/nix/store/4zzzc02npmdffi7gdsqn1lgn6byam8j3-glib-2" label="kernel")
Oct 17 20:15:39 ford systemd[2027]: Starting Tracker metadata database store and lookup manager...
Oct 17 20:15:39 ford gnome-session-binary[12484]: Entering running state
Oct 17 20:15:39 ford keybase_autostart.desktop[12691]: env: ‘run_keybase’: No such file or directory
Oct 17 20:15:39 ford dbus-daemon[2033]: [session uid=1000 pid=2033] Successfully activated service 'org.freedesktop.Tracker1'
Oct 17 20:15:39 ford systemd[2027]: Started Tracker metadata database store and lookup manager.
Oct 17 20:15:39 ford tracker-store.desktop[12683]: (uint32 1,)
Oct 17 20:15:39 ford cupsd[1276]: Expiring subscriptions...
Oct 17 20:15:39 ford org.gnome.SettingsDaemon.Wacom.desktop[12577]: xkbcommon: ERROR: Key "<CAPS>" added to modifier map for multiple modifiers; Using Control, ignoring Lock
Oct 17 20:15:39 ford kernel: .pasystray-wrap[12680]: segfault at 10 ip 000000000040bbf7 sp 00007ffe1c2bd980 error 4 in .pasystray-wrapped[405000+7000]
Oct 17 20:15:39 ford kernel: Code: 5d 48 89 c6 41 5c e9 58 96 ff ff 0f 1f 84 00 00 00 00 00 48 83 ec 08 e8 87 a0 ff ff 48 89 05 88 66 00 00 48 8b 80 e8 00 00 00 <48> 8b 40 10 48 89 05 6e 66 00 00 48 83 c4 08 c3 66 0f 1f 84 00 00
Oct 17 20:15:39 ford systemd[1]: Started Process Core Dump (PID 12732/UID 0).
Oct 17 20:15:39 ford org.gnome.Evolution-alarm-notify.desktop[12682]: xkbcommon: ERROR: Key "<CAPS>" added to modifier map for multiple modifiers; Using Control, ignoring Lock
Oct 17 20:15:39 ford .gnome-software[12676]: GError set over the top of a previous GError or uninitialized memory.
                                             This indicates a bug in someone's code. You must ensure an error is NULL before it's set.
                                             The overwriting error message was: Error opening directory “/usr/share/metainfo”: No such file or directory
Oct 17 20:15:39 ford .gnome-software[12676]: GError set over the top of a previous GError or uninitialized memory.
                                             This indicates a bug in someone's code. You must ensure an error is NULL before it's set.
                                             The overwriting error message was: Error opening directory “/usr/share/applications”: No such file or directory
Oct 17 20:15:39 ford .gnome-software[12676]: xb_builder_ensure: assertion 'error == NULL || *error == NULL' failed
Oct 17 20:15:39 ford dbus-daemon[1098]: [system] Activating via systemd: service name='org.freedesktop.Flatpak.SystemHelper' unit='flatpak-system-helper.service' requested by ':1.1139' (uid=1000 pid=12676 comm="/nix/store/64w4nd5iaj9sj076ldyqjqlh0vhqzfh0-gnome-" label="kernel")
Oct 17 20:15:39 ford dbus-daemon[1098]: [system] Activation via systemd failed for unit 'flatpak-system-helper.service': Unit flatpak-system-helper.service not found.
Oct 17 20:15:39 ford .gnome-software[12676]: enabled plugins: desktop-categories, fwupd, os-release, packagekit, packagekit-local, packagekit-offline, packagekit-proxy, packagekit-refine-repos, packagekit-refresh, packagekit-upgrade, packagekit-url-to-app, shell-extensions, desktop-menu-path, epiphany, flatpak, hardcoded-blacklist, hardcoded-featured, hardcoded-popular, packagekit-refine, rewrite-resource, odrs, packagekit-history, provenance, systemd-updates, generic-updates, provenance-license, icons, key-colors, key-colors-metadata
Oct 17 20:15:39 ford .gnome-software[12676]: disabled plugins: dpkg, dummy, fedora-pkgdb-collections, repos, appstream
Oct 17 20:15:40 ford .gnome-software[12676]: not GsPlugin error FwupdError:10: The name org.freedesktop.fwupd was not provided by any .service files
Oct 17 20:15:40 ford .gnome-software[12676]: not handling error failed for action refresh: The name org.freedesktop.fwupd was not provided by any .service files
Oct 17 20:15:40 ford gnome-software-service.desktop[12676]: xkbcommon: ERROR: Key "<CAPS>" added to modifier map for multiple modifiers; Using Control, ignoring Lock
Oct 17 20:15:40 ford .gnome-software[12676]: not handling error not-supported for action get-updates-historical: The name org.freedesktop.fwupd was not provided by any .service files
Oct 17 20:15:40 ford .gnome-software[12676]: not handling error not-supported for action refresh: RefreshCache not supported by backend
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activating via systemd: service name='org.freedesktop.Flatpak.SystemHelper' unit='flatpak-system-helper.service' requested by ':1.1139' (uid=1000 pid=12676 comm="/nix/store/64w4nd5iaj9sj076ldyqjqlh0vhqzfh0-gnome-" label="kernel")
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activation via systemd failed for unit 'flatpak-system-helper.service': Unit flatpak-system-helper.service not found.
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activating via systemd: service name='org.freedesktop.Flatpak.SystemHelper' unit='flatpak-system-helper.service' requested by ':1.1139' (uid=1000 pid=12676 comm="/nix/store/64w4nd5iaj9sj076ldyqjqlh0vhqzfh0-gnome-" label="kernel")
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activation via systemd failed for unit 'flatpak-system-helper.service': Unit flatpak-system-helper.service not found.
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activating via systemd: service name='org.freedesktop.Flatpak.SystemHelper' unit='flatpak-system-helper.service' requested by ':1.1139' (uid=1000 pid=12676 comm="/nix/store/64w4nd5iaj9sj076ldyqjqlh0vhqzfh0-gnome-" label="kernel")
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activation via systemd failed for unit 'flatpak-system-helper.service': Unit flatpak-system-helper.service not found.
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activating via systemd: service name='org.freedesktop.Flatpak.SystemHelper' unit='flatpak-system-helper.service' requested by ':1.1139' (uid=1000 pid=12676 comm="/nix/store/64w4nd5iaj9sj076ldyqjqlh0vhqzfh0-gnome-" label="kernel")
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activation via systemd failed for unit 'flatpak-system-helper.service': Unit flatpak-system-helper.service not found.
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activating via systemd: service name='org.freedesktop.Flatpak.SystemHelper' unit='flatpak-system-helper.service' requested by ':1.1139' (uid=1000 pid=12676 comm="/nix/store/64w4nd5iaj9sj076ldyqjqlh0vhqzfh0-gnome-" label="kernel")
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activation via systemd failed for unit 'flatpak-system-helper.service': Unit flatpak-system-helper.service not found.
Oct 17 20:15:40 ford .gnome-software[12676]: Only 0 apps for recent list, hiding
Oct 17 20:15:40 ford .gnome-software[12676]: hiding category productivity featured applications: found only 0 to show, need at least 9
Oct 17 20:15:40 ford .gnome-software[12676]: hiding category graphics featured applications: found only 0 to show, need at least 9
Oct 17 20:15:40 ford .gnome-software[12676]: failed to get featured apps: no apps to show
Oct 17 20:15:40 ford blueman.desktop[12695]: blueman-applet 20.15.40 ERROR    PluginManager:90 load_plugin: Unable to load plugin module GameControllerWakelock
Oct 17 20:15:40 ford blueman.desktop[12695]: Traceback (most recent call last):
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/PluginManager.py", line 88, in load_plugin
Oct 17 20:15:40 ford blueman.desktop[12695]:     importlib.import_module(self.module_path.__name__ + ".%s" % plugin)
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/dxk1vqyhfmjk2ivxcrfw85k8kqsrzhhg-python3-3.7.4/lib/python3.7/importlib/__init__.py", line 127, in import_module
Oct 17 20:15:40 ford blueman.desktop[12695]:     return _bootstrap._gcd_import(name[level:], package, level)
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "<frozen importlib._bootstrap>", line 1006, in _gcd_import
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "<frozen importlib._bootstrap>", line 983, in _find_and_load
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "<frozen importlib._bootstrap>", line 967, in _find_and_load_unlocked
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "<frozen importlib._bootstrap>", line 677, in _load_unlocked
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "<frozen importlib._bootstrap_external>", line 728, in exec_module
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/plugins/applet/GameControllerWakelock.py", line 14, in <module>
Oct 17 20:15:40 ford blueman.desktop[12695]:     raise ImportError('This is not an X11 screen')
Oct 17 20:15:40 ford blueman.desktop[12695]: ImportError: This is not an X11 screen
Oct 17 20:15:40 ford .gnome-software[12676]: Only 0 apps for popular list, hiding
Oct 17 20:15:40 ford systemd-coredump[12736]: Process 12680 (.pasystray-wrap) of user 1000 dumped core.
Oct 17 20:15:40 ford .gnome-software[12676]: g_variant_get_double: assertion 'g_variant_is_of_type (value, G_VARIANT_TYPE_DOUBLE)' failed
Oct 17 20:15:40 ford systemd[1]: systemd-coredump@3-12732-0.service: Succeeded.
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activating via systemd: service name='org.freedesktop.Flatpak.SystemHelper' unit='flatpak-system-helper.service' requested by ':1.1139' (uid=1000 pid=12676 comm="/nix/store/64w4nd5iaj9sj076ldyqjqlh0vhqzfh0-gnome-" label="kernel")
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activation via systemd failed for unit 'flatpak-system-helper.service': Unit flatpak-system-helper.service not found.
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activating via systemd: service name='org.freedesktop.Flatpak.SystemHelper' unit='flatpak-system-helper.service' requested by ':1.1139' (uid=1000 pid=12676 comm="/nix/store/64w4nd5iaj9sj076ldyqjqlh0vhqzfh0-gnome-" label="kernel")
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activation via systemd failed for unit 'flatpak-system-helper.service': Unit flatpak-system-helper.service not found.
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activating via systemd: service name='org.freedesktop.Flatpak.SystemHelper' unit='flatpak-system-helper.service' requested by ':1.1139' (uid=1000 pid=12676 comm="/nix/store/64w4nd5iaj9sj076ldyqjqlh0vhqzfh0-gnome-" label="kernel")
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activation via systemd failed for unit 'flatpak-system-helper.service': Unit flatpak-system-helper.service not found.
Oct 17 20:15:40 ford .gnome-software[12676]: can't reliably fixup error code 36 in domain g-io-error-quark
Oct 17 20:15:40 ford .gnome-software[12676]: updates-shell: failed to get updates: no plugin could handle get-updates
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activating via systemd: service name='org.blueman.Mechanism' unit='blueman-mechanism.service' requested by ':1.1140' (uid=1000 pid=12695 comm="/nix/store/dxk1vqyhfmjk2ivxcrfw85k8kqsrzhhg-python" label="kernel")
Oct 17 20:15:40 ford dbus-daemon[1098]: [system] Activation via systemd failed for unit 'blueman-mechanism.service': Unit blueman-mechanism.service not found.
Oct 17 20:15:40 ford blueman.desktop[12695]: blueman-applet 20.15.40 ERROR    BasePlugin:76 _load     : Error calling StartServiceByName for org.blueman.Mechanism: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit blueman-mechanism.service not found.
Oct 17 20:15:40 ford blueman.desktop[12695]: Traceback (most recent call last):
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/DBusProxies.py", line 36, in __init__
Oct 17 20:15:40 ford blueman.desktop[12695]:     self.init()
Oct 17 20:15:40 ford blueman.desktop[12695]: gi.repository.GLib.GError: g-io-error-quark: Error calling StartServiceByName for org.blueman.Mechanism: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit blueman-mechanism.service not found. (36)
Oct 17 20:15:40 ford blueman.desktop[12695]: During handling of the above exception, another exception occurred:
Oct 17 20:15:40 ford blueman.desktop[12695]: Traceback (most recent call last):
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/plugins/BasePlugin.py", line 70, in _load
Oct 17 20:15:40 ford blueman.desktop[12695]:     self.on_load()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/plugins/applet/Networking.py", line 24, in on_load
Oct 17 20:15:40 ford blueman.desktop[12695]:     self.load_nap_settings()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/plugins/applet/Networking.py", line 45, in load_nap_settings
Oct 17 20:15:40 ford blueman.desktop[12695]:     m = Mechanism()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/DBusProxies.py", line 15, in __call__
Oct 17 20:15:40 ford blueman.desktop[12695]:     cls._instance = super().__call__(*args, **kwargs)
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/DBusProxies.py", line 44, in __init__
Oct 17 20:15:40 ford blueman.desktop[12695]:     object_path="/org/blueman/mechanism", systembus=True, *args, **kwargs)
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/DBusProxies.py", line 38, in __init__
Oct 17 20:15:40 ford blueman.desktop[12695]:     raise DBusProxyFailed(e.message)
Oct 17 20:15:40 ford blueman.desktop[12695]: blueman.main.DBusProxies.DBusProxyFailed: Error calling StartServiceByName for org.blueman.Mechanism: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit blueman-mechanism.service not found.
Oct 17 20:15:40 ford blueman.desktop[12695]: blueman-applet 20.15.40 ERROR    PluginManager:161 __load_plugin: Failed to load Networking
Oct 17 20:15:40 ford blueman.desktop[12695]: Traceback (most recent call last):
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/DBusProxies.py", line 36, in __init__
Oct 17 20:15:40 ford blueman.desktop[12695]:     self.init()
Oct 17 20:15:40 ford blueman.desktop[12695]: gi.repository.GLib.GError: g-io-error-quark: Error calling StartServiceByName for org.blueman.Mechanism: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit blueman-mechanism.service not found. (36)
Oct 17 20:15:40 ford blueman.desktop[12695]: During handling of the above exception, another exception occurred:
Oct 17 20:15:40 ford blueman.desktop[12695]: Traceback (most recent call last):
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/PluginManager.py", line 159, in __load_plugin
Oct 17 20:15:40 ford blueman.desktop[12695]:     inst._load()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/plugins/AppletPlugin.py", line 57, in _load
Oct 17 20:15:40 ford blueman.desktop[12695]:     super()._load()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/plugins/BasePlugin.py", line 70, in _load
Oct 17 20:15:40 ford blueman.desktop[12695]:     self.on_load()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/plugins/applet/Networking.py", line 24, in on_load
Oct 17 20:15:40 ford blueman.desktop[12695]:     self.load_nap_settings()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/plugins/applet/Networking.py", line 45, in load_nap_settings
Oct 17 20:15:40 ford blueman.desktop[12695]:     m = Mechanism()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/DBusProxies.py", line 15, in __call__
Oct 17 20:15:40 ford blueman.desktop[12695]:     cls._instance = super().__call__(*args, **kwargs)
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/DBusProxies.py", line 44, in __init__
Oct 17 20:15:40 ford blueman.desktop[12695]:     object_path="/org/blueman/mechanism", systembus=True, *args, **kwargs)
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/DBusProxies.py", line 38, in __init__
Oct 17 20:15:40 ford blueman.desktop[12695]: blueman-applet version 2.1.1 starting
Oct 17 20:15:40 ford blueman.desktop[12695]:     raise DBusProxyFailed(e.message)
Oct 17 20:15:40 ford blueman.desktop[12695]: blueman.main.DBusProxies.DBusProxyFailed: Error calling StartServiceByName for org.blueman.Mechanism: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit blueman-mechanism.service not found.
Oct 17 20:15:40 ford blueman.desktop[12695]: Traceback (most recent call last):
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/DBusProxies.py", line 36, in __init__
Oct 17 20:15:40 ford blueman.desktop[12695]:     self.init()
Oct 17 20:15:40 ford blueman.desktop[12695]: gi.repository.GLib.Error: g-io-error-quark: Error calling StartServiceByName for org.blueman.Mechanism: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit blueman-mechanism.service not found. (36)
Oct 17 20:15:40 ford blueman.desktop[12695]: During handling of the above exception, another exception occurred:
Oct 17 20:15:40 ford blueman.desktop[12695]: Traceback (most recent call last):
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/bin/..blueman-applet-wrapped-wrapped", line 43, in <module>
Oct 17 20:15:40 ford blueman.desktop[12695]:     BluemanApplet()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/Applet.py", line 34, in __init__
Oct 17 20:15:40 ford blueman.desktop[12695]:     self.Plugins.load_plugin()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/PluginManager.py", line 121, in load_plugin
Oct 17 20:15:40 ford blueman.desktop[12695]:     self.__load_plugin(cls)
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/PluginManager.py", line 159, in __load_plugin
Oct 17 20:15:40 ford blueman.desktop[12695]:     inst._load()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/plugins/AppletPlugin.py", line 57, in _load
Oct 17 20:15:40 ford blueman.desktop[12695]:     super()._load()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/plugins/BasePlugin.py", line 70, in _load
Oct 17 20:15:40 ford blueman.desktop[12695]:     self.on_load()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/plugins/applet/Networking.py", line 24, in on_load
Oct 17 20:15:40 ford blueman.desktop[12695]:     self.load_nap_settings()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/plugins/applet/Networking.py", line 45, in load_nap_settings
Oct 17 20:15:40 ford blueman.desktop[12695]:     m = Mechanism()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/DBusProxies.py", line 15, in __call__
Oct 17 20:15:40 ford blueman.desktop[12695]:     cls._instance = super().__call__(*args, **kwargs)
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/DBusProxies.py", line 44, in __init__
Oct 17 20:15:40 ford blueman.desktop[12695]:     object_path="/org/blueman/mechanism", systembus=True, *args, **kwargs)
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/DBusProxies.py", line 38, in __init__
Oct 17 20:15:40 ford blueman.desktop[12695]:     raise DBusProxyFailed(e.message)
Oct 17 20:15:40 ford blueman.desktop[12695]: blueman.main.DBusProxies.DBusProxyFailed: Error calling StartServiceByName for org.blueman.Mechanism: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit blueman-mechanism.service not found.
Oct 17 20:15:40 ford gnome-shell[12528]: GNOME Shell started at Thu Oct 17 2019 20:15:38 GMT-0400 (EDT)
Oct 17 20:15:40 ford dbus-daemon[2033]: [session uid=1000 pid=2033] Activating via systemd: service name='org.blueman.Applet' unit='blueman-applet.service' requested by ':1.1372' (uid=1000 pid=12761 comm="/nix/store/dxk1vqyhfmjk2ivxcrfw85k8kqsrzhhg-python" label="kernel")
Oct 17 20:15:40 ford dbus-daemon[2033]: [session uid=1000 pid=2033] Activation via systemd failed for unit 'blueman-applet.service': Unit blueman-applet.service not found.
Oct 17 20:15:40 ford blueman.desktop[12695]: blueman-tray version 2.1.1 starting
Oct 17 20:15:40 ford blueman.desktop[12695]: Traceback (most recent call last):
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/DBusProxies.py", line 36, in __init__
Oct 17 20:15:40 ford blueman.desktop[12695]:     self.init()
Oct 17 20:15:40 ford blueman.desktop[12695]: gi.repository.GLib.Error: g-io-error-quark: Error calling StartServiceByName for org.blueman.Applet: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit blueman-applet.service not found. (36)
Oct 17 20:15:40 ford blueman.desktop[12695]: During handling of the above exception, another exception occurred:
Oct 17 20:15:40 ford blueman.desktop[12695]: Traceback (most recent call last):
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/bin/..blueman-tray-wrapped-wrapped", line 41, in <module>
Oct 17 20:15:40 ford blueman.desktop[12695]:     BluemanTray()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/Tray.py", line 16, in __init__
Oct 17 20:15:40 ford blueman.desktop[12695]:     applet = AppletService()
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/DBusProxies.py", line 15, in __call__
Oct 17 20:15:40 ford blueman.desktop[12695]:     cls._instance = super().__call__(*args, **kwargs)
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/DBusProxies.py", line 50, in __init__
Oct 17 20:15:40 ford blueman.desktop[12695]:     object_path="/org/blueman/applet", *args, **kwargs)
Oct 17 20:15:40 ford blueman.desktop[12695]:   File "/nix/store/q1rgbcvii9hra3af8x8sifc2wi6wk2a8-blueman-2.1.1/lib/python3.7/site-packages/blueman/main/DBusProxies.py", line 38, in __init__
Oct 17 20:15:40 ford blueman.desktop[12695]:     raise DBusProxyFailed(e.message)
Oct 17 20:15:40 ford blueman.desktop[12695]: blueman.main.DBusProxies.DBusProxyFailed: Error calling StartServiceByName for org.blueman.Applet: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit blueman-applet.service not found.
Oct 17 20:15:45 ford systemd[1]: Starting Intel Undervolting Service...
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # _g_io_module_get_default: Found default implementation dconf (DConfSettingsBackend) for ‘gsettings-backend’
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # watch_fast: "/org/gnome/desktop/interface/" (establishing: 0, active: 0)
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # watch_fast: "/org/gnome/settings-daemon/peripherals/mouse/" (establishing: 0, active: 0)
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # watch_fast: "/org/gnome/desktop/sound/" (establishing: 0, active: 0)
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # watch_fast: "/org/gnome/desktop/privacy/" (establishing: 0, active: 0)
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # watch_fast: "/org/gnome/desktop/wm/preferences/" (establishing: 0, active: 0)
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # watch_fast: "/org/gnome/settings-daemon/plugins/xsettings/" (establishing: 0, active: 0)
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # watch_fast: "/org/gnome/desktop/a11y/" (establishing: 0, active: 0)
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # watch_established: "/org/gnome/desktop/interface/" (establishing: 1)
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # watch_established: "/org/gnome/settings-daemon/peripherals/mouse/" (establishing: 1)
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # watch_established: "/org/gnome/desktop/sound/" (establishing: 1)
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # watch_established: "/org/gnome/desktop/privacy/" (establishing: 1)
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # watch_established: "/org/gnome/desktop/wm/preferences/" (establishing: 1)
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # watch_established: "/org/gnome/settings-daemon/plugins/xsettings/" (establishing: 1)
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # watch_established: "/org/gnome/desktop/a11y/" (establishing: 1)
Oct 17 20:15:45 ford systemd[1]: undervolt.service: Succeeded.
Oct 17 20:15:45 ford systemd[1]: Started Intel Undervolting Service.
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # _g_io_module_get_default: Found default implementation gvfs (GDaemonVfs) for ‘gio-vfs’
Oct 17 20:15:45 ford dbus-daemon[2033]: [session uid=1000 pid=2033] Activating via systemd: service name='org.gnome.Terminal' unit='gnome-terminal-server.service' requested by ':1.1374' (uid=1000 pid=12772 comm="/run/current-system/sw/bin/gnome-terminal " label="kernel")
Oct 17 20:15:45 ford systemd[2027]: gnome-terminal-server.service: Found left-over process 29979 (gpg-agent) in control group while starting unit. Ignoring.
Oct 17 20:15:45 ford systemd[2027]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
Oct 17 20:15:45 ford systemd[2027]: gnome-terminal-server.service: Found left-over process 30079 (postgres) in control group while starting unit. Ignoring.
Oct 17 20:15:45 ford systemd[2027]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
Oct 17 20:15:45 ford systemd[2027]: gnome-terminal-server.service: Found left-over process 30081 (postgres) in control group while starting unit. Ignoring.
Oct 17 20:15:45 ford systemd[2027]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
Oct 17 20:15:45 ford systemd[2027]: gnome-terminal-server.service: Found left-over process 30082 (postgres) in control group while starting unit. Ignoring.
Oct 17 20:15:45 ford systemd[2027]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
Oct 17 20:15:45 ford systemd[2027]: gnome-terminal-server.service: Found left-over process 30083 (postgres) in control group while starting unit. Ignoring.
Oct 17 20:15:45 ford systemd[2027]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
Oct 17 20:15:45 ford systemd[2027]: gnome-terminal-server.service: Found left-over process 30084 (postgres) in control group while starting unit. Ignoring.
Oct 17 20:15:45 ford systemd[2027]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
Oct 17 20:15:45 ford systemd[2027]: gnome-terminal-server.service: Found left-over process 30085 (postgres) in control group while starting unit. Ignoring.
Oct 17 20:15:45 ford systemd[2027]: This usually indicates unclean termination of a previous run, or service implementation deficiencies.
Oct 17 20:15:45 ford systemd[2027]: Starting GNOME Terminal Server...
Oct 17 20:15:45 ford gnome-terminal-server[12779]: Display does not support owner-change; copy/paste will be broken!
Oct 17 20:15:45 ford dbus-daemon[2033]: [session uid=1000 pid=2033] Successfully activated service 'org.gnome.Terminal'
Oct 17 20:15:45 ford systemd[2027]: Started GNOME Terminal Server.
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # watch_fast: "/org/gnome/terminal/legacy/" (establishing: 0, active: 0)
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # unwatch_fast: "/org/gnome/terminal/legacy/" (active: 0, establishing: 1)
Oct 17 20:15:45 ford org.gnome.Terminal.desktop[12528]: # watch_established: "/org/gnome/terminal/legacy/" (establishing: 0)
Oct 17 20:15:45 ford gnome-terminal-server[12779]: xkbcommon: ERROR: Key "<CAPS>" added to modifier map for multiple modifiers; Using Control, ignoring Lock
Oct 17 20:15:47 ford cupsd[1276]: Expiring subscriptions...
Oct 17 20:15:47 ford cupsd[1276]: REQUEST localhost - - "POST / HTTP/1.1" 200 151 Cancel-Subscription client-error-not-found
Oct 17 20:15:47 ford at-spi-bus-launcher[12350]: X connection to :1024 broken (explicit kill or server shutdown).
Oct 17 20:15:47 ford .gsd-xsettings-[12382]: gsd-xsettings: Fatal IO error 11 (Resource temporarily unavailable) on X server :1024.
Oct 17 20:15:47 ford .gsd-color-wrap[12402]: gsd-color: Fatal IO error 11 (Resource temporarily unavailable) on X server :1024.
Oct 17 20:15:47 ford .gsd-media-keys[12434]: gsd-media-keys: Fatal IO error 11 (Resource temporarily unavailable) on X server :1024.
Oct 17 20:15:47 ford .gsd-clipboard-[12380]: gsd-clipboard: Fatal IO error 11 (Resource temporarily unavailable) on X server :1024.
Oct 17 20:15:47 ford .gsd-keyboard-w[12406]: gsd-keyboard: Fatal IO error 11 (Resource temporarily unavailable) on X server :1024.
Oct 17 20:15:47 ford .gsd-power-wrap[12392]: gsd-power: Fatal IO error 11 (Resource temporarily unavailable) on X server :1024.
Oct 17 20:15:47 ford .gnome-shell-wr[12328]: Connection to xwayland lost
Oct 17 20:15:47 ford systemd-logind[1289]: Session c2 logged out. Waiting for processes to exit.
Oct 17 20:15:47 ford gnome-session[12319]: gnome-session-binary[12319]: WARNING: App 'org.gnome.SettingsDaemon.Clipboard.desktop' exited with code 1
Oct 17 20:15:47 ford gnome-session[12319]: gnome-session-binary[12319]: WARNING: App 'org.gnome.SettingsDaemon.Power.desktop' exited with code 1
Oct 17 20:15:47 ford gnome-session[12319]: gnome-session-binary[12319]: WARNING: App 'org.gnome.SettingsDaemon.Keyboard.desktop' exited with code 1
Oct 17 20:15:47 ford gnome-session-binary[12319]: WARNING: App 'org.gnome.SettingsDaemon.Clipboard.desktop' exited with code 1
Oct 17 20:15:47 ford gnome-session[12319]: gnome-session-binary[12319]: WARNING: App 'org.gnome.SettingsDaemon.MediaKeys.desktop' exited with code 1
Oct 17 20:15:47 ford gnome-session-binary[12319]: WARNING: App 'org.gnome.SettingsDaemon.Power.desktop' exited with code 1
Oct 17 20:15:47 ford gnome-session-binary[12319]: WARNING: App 'org.gnome.SettingsDaemon.Keyboard.desktop' exited with code 1
Oct 17 20:15:47 ford gnome-session-binary[12319]: WARNING: App 'org.gnome.SettingsDaemon.MediaKeys.desktop' exited with code 1
Oct 17 20:15:47 ford gnome-session[12319]: gnome-session-binary[12319]: WARNING: App 'org.gnome.SettingsDaemon.XSettings.desktop' exited with code 1
Oct 17 20:15:47 ford gnome-session[12319]: gnome-session-binary[12319]: WARNING: App 'org.gnome.SettingsDaemon.Color.desktop' exited with code 1
Oct 17 20:15:47 ford gnome-session-binary[12319]: WARNING: App 'org.gnome.SettingsDaemon.XSettings.desktop' exited with code 1
Oct 17 20:15:47 ford gnome-session-binary[12319]: WARNING: App 'org.gnome.SettingsDaemon.Color.desktop' exited with code 1
Oct 17 20:15:47 ford polkitd[1157]: Unregistered Authentication Agent for unix-session:c2 (system bus name :1.1099, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8) (disconnected from bus)
Oct 17 20:15:47 ford gnome-session-binary[12319]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
Oct 17 20:15:47 ford gnome-session-binary[12319]: Unrecoverable failure in required component org.gnome.Shell.desktop
Oct 17 20:15:47 ford gnome-session[12319]: gnome-session-binary[12319]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.6, NixOS, 19.09.840.8bf142e001b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.840.8bf142e001b, unstable-20.03pre196836.1c40ee6fc44"`
 - channels(mog): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

mog@ford:~ $

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71305
