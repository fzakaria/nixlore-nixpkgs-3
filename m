From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Mon, 25 Sep 2017 13:16:59 +0000
Message-ID: <29392.c331877572@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-331877572
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, about the automate review request. I accidentally pushed unstable commits which are not yet in staging.

---

I modified the gobjectIntrospection patch to allow setting lib subdirectory. It is pretty ugly though.

Now there are me other issues:
```
Sep 25 14:23:59 kaiser .gnome-shell-wr[1141]: JS WARNING: [resource:///org/gnome/shell/ui/main.js 314]: reference to undefined property "MetaStage"
Sep 25 14:23:59 kaiser .gnome-shell-wr[1141]: JS WARNING: [resource:///org/gnome/shell/ui/layout.js 217]: reference to undefined property "MetaWindowGroup"
Sep 25 14:23:59 kaiser .gnome-shell-wr[1141]: JS WARNING: [resource:///org/gnome/shell/ui/osdMonitorLabeler.js 59]: reference to undefined property "MetaDBusDisplayConfigSkeleton"
Sep 25 14:24:02 kaiser .gnome-shell-wr[1141]: JS WARNING: [resource:///org/gnome/shell/ui/slider.js 38]: reference to undefined property "CallyActor"
```
There is also an error about PermissionStore missing, we should package flatpak.
```
Sep 25 14:24:25 kaiser .gnome-shell-wr[1141]: Error looking up permission: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.impl.portal.PermissionStore was not provided by any .service files
```
Complete post-login journal
```
Sep 25 15:09:26 kaiser systemd[1]: session-c1.scope: Killing process 800 (lightdm) with signal SIGTERM.
Sep 25 15:09:26 kaiser systemd[1]: session-c1.scope: Killing process 810 (.lightdm-gtk-gr) with signal SIGTERM.
Sep 25 15:09:26 kaiser systemd[1]: Stopping Session c1 of user lightdm.
Sep 25 15:09:26 kaiser lightdm[800]: pam_unix(lightdm-greeter:session): session closed for user lightdm
Sep 25 15:09:26 kaiser systemd[1]: Stopped Session c1 of user lightdm.
Sep 25 15:09:26 kaiser systemd-logind[645]: Removed session c1.
Sep 25 15:09:26 kaiser systemd[1]: Stopping User Manager for UID 78...
Sep 25 15:09:26 kaiser lightdm[664]: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
Sep 25 15:09:26 kaiser lightdm[975]: pam_unix(lightdm:session): session opened for user jtojnar by (uid=0)
Sep 25 15:09:26 kaiser systemd[1]: Started Session 4 of user jtojnar.
Sep 25 15:09:26 kaiser systemd[803]: Stopped target Default.
Sep 25 15:09:26 kaiser systemd[803]: Stopped target Basic System.
Sep 25 15:09:26 kaiser systemd[803]: Stopped target Paths.
Sep 25 15:09:26 kaiser systemd[803]: Stopped target Timers.
Sep 25 15:09:26 kaiser systemd[803]: Stopped target Sockets.
Sep 25 15:09:26 kaiser systemd[803]: Closed Sound System.
Sep 25 15:09:26 kaiser systemd[803]: Reached target Shutdown.
Sep 25 15:09:26 kaiser systemd[803]: Starting Exit the Session...
Sep 25 15:09:26 kaiser systemd-logind[645]: New session 4 of user jtojnar.
Sep 25 15:09:26 kaiser systemd[803]: Received SIGRTMIN+24 from PID 982 (kill).
Sep 25 15:09:26 kaiser systemd[1]: Stopped User Manager for UID 78.
Sep 25 15:09:26 kaiser systemd[1]: Removed slice User Slice of lightdm.
Sep 25 15:09:27 kaiser dbus[646]: [system] Activating via systemd: service name='org.freedesktop.RealtimeKit1' unit='rtkit-daemon.service'
Sep 25 15:09:27 kaiser systemd[1]: Starting RealtimeKit Scheduling Policy Service...
Sep 25 15:09:27 kaiser dbus[646]: [system] Successfully activated service 'org.freedesktop.RealtimeKit1'
Sep 25 15:09:27 kaiser systemd[1]: Started RealtimeKit Scheduling Policy Service.
Sep 25 15:09:27 kaiser rtkit-daemon[1012]: Successfully called chroot.
Sep 25 15:09:27 kaiser rtkit-daemon[1012]: Successfully dropped privileges.
Sep 25 15:09:27 kaiser rtkit-daemon[1012]: Successfully limited resources.
Sep 25 15:09:27 kaiser rtkit-daemon[1012]: Running.
Sep 25 15:09:27 kaiser rtkit-daemon[1012]: Watchdog thread running.
Sep 25 15:09:27 kaiser rtkit-daemon[1012]: Canary thread running.
Sep 25 15:09:27 kaiser rtkit-daemon[1012]: Successfully made thread 1011 of process 1011 (/nix/store/l9hwdmkz4f0dw67lc7k0sb861d2342bs-pulseaudio-11.0/bin/pulseaudio) owned by 'jtojnar' high priority at nice level -11.
Sep 25 15:09:27 kaiser rtkit-daemon[1012]: Supervising 1 threads of 1 processes of 1 users.
Sep 25 15:09:27 kaiser systemd[811]: Starting Sound Service...
Sep 25 15:09:27 kaiser pulseaudio[1011]: bind(): Address already in use
Sep 25 15:09:27 kaiser pulseaudio[1011]: Failed to load module "module-native-protocol-unix" (argument: ""): initialization failed.
Sep 25 15:09:27 kaiser pulseaudio[1011]: Module load failed.
Sep 25 15:09:27 kaiser pulseaudio[1011]: Failed to initialize daemon.
Sep 25 15:09:27 kaiser xsession[983]: E: [pulseaudio] main.c: Daemon startup failed.
Sep 25 15:09:27 kaiser rtkit-daemon[1012]: Successfully made thread 1015 of process 1015 (/nix/store/l9hwdmkz4f0dw67lc7k0sb861d2342bs-pulseaudio-11.0/bin/pulseaudio) owned by 'jtojnar' high priority at nice level -11.
Sep 25 15:09:27 kaiser rtkit-daemon[1012]: Supervising 1 threads of 1 processes of 1 users.
Sep 25 15:09:27 kaiser pulseaudio[1015]: W: [pulseaudio] server-lookup.c: Unable to contact D-Bus: org.freedesktop.DBus.Error.NotSupported: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
Sep 25 15:09:27 kaiser pulseaudio[1015]: W: [pulseaudio] main.c: Unable to contact D-Bus: org.freedesktop.DBus.Error.NotSupported: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
Sep 25 15:09:27 kaiser systemd[811]: Started Sound Service.
Sep 25 15:09:27 kaiser pulseaudio[1015]: E: [pulseaudio] ltdl-bind-now.c: Failed to open module module-x11-publish.so: module-x11-publish.so: cannot open shared object file: No such file or directory
Sep 25 15:09:27 kaiser pulseaudio[1015]: E: [pulseaudio] module.c: Failed to open module "module-x11-publish".
Sep 25 15:09:27 kaiser xsession[983]: Failure: Module initialization failed
Sep 25 15:09:27 kaiser systemd[811]: Reached target Current graphical user session.
Sep 25 15:09:27 kaiser xsession[983]: /nix/store/4db3nhzlxhc9n7nr0aaghnijcbs0mjch-xsession: Window manager 'gnome3' not found.
Sep 25 15:09:27 kaiser xsession[983]: dbus-update-activation-environment: warning: error sending to systemd: org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Sep 25 15:09:28 kaiser kernel: fuse init (API version 7.26)
Sep 25 15:09:28 kaiser systemd[1]: Mounting FUSE Control File System...
Sep 25 15:09:28 kaiser systemd[1]: Mounted FUSE Control File System.
Sep 25 15:09:29 kaiser org.a11y.Bus[997]: Activating service name='org.a11y.atspi.Registry'
Sep 25 15:09:29 kaiser org.a11y.Bus[997]: Successfully activated service 'org.a11y.atspi.Registry'
Sep 25 15:09:29 kaiser org.a11y.atspi.Registry[1065]: SpiRegistry daemon is running with well-known name - org.a11y.atspi.Registry
Sep 25 15:09:30 kaiser gnome-keyring-daemon[1090]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Sep 25 15:09:30 kaiser .gnome-keyring-[1090]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Sep 25 15:09:30 kaiser gnome-keyring-daemon[1089]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Sep 25 15:09:30 kaiser .gnome-keyring-[1089]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Sep 25 15:09:30 kaiser gnome-keyring-daemon[1091]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Sep 25 15:09:30 kaiser .gnome-keyring-[1091]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Sep 25 15:09:30 kaiser gnome-keyring-ssh.desktop[1086]: SSH_AUTH_SOCK=/run/user/1000/keyring/ssh
Sep 25 15:09:31 kaiser dbus[646]: [system] Activating via systemd: service name='org.freedesktop.UPower' unit='upower.service'
Sep 25 15:09:31 kaiser systemd[1]: Starting Power Management Daemon...
Sep 25 15:09:31 kaiser dbus[646]: [system] Successfully activated service 'org.freedesktop.UPower'
Sep 25 15:09:31 kaiser systemd[1]: Started Power Management Daemon.
Sep 25 15:09:34 kaiser .gnome-shell-wr[1101]: JS WARNING: [resource:///org/gnome/shell/ui/main.js 314]: reference to undefined property "MetaStage"
Sep 25 15:09:34 kaiser .gnome-shell-wr[1101]: JS WARNING: [resource:///org/gnome/shell/ui/layout.js 217]: reference to undefined property "MetaWindowGroup"
Sep 25 15:09:34 kaiser .gnome-shell-wr[1101]: JS WARNING: [resource:///org/gnome/shell/ui/osdMonitorLabeler.js 59]: reference to undefined property "MetaDBusDisplayConfigSkeleton"
Sep 25 15:09:37 kaiser .gnome-shell-wr[1101]: JS WARNING: [resource:///org/gnome/shell/ui/slider.js 38]: reference to undefined property "CallyActor"
Sep 25 15:09:38 kaiser dbus[646]: [system] Activating via systemd: service name='org.freedesktop.GeoClue2' unit='geoclue.service'
Sep 25 15:09:38 kaiser systemd[1]: Starting Location Lookup Service...
Sep 25 15:09:38 kaiser dbus[646]: [system] Activating via systemd: service name='fi.w1.wpa_supplicant1' unit='wpa_supplicant.service'
Sep 25 15:09:38 kaiser systemd[1]: Starting WPA supplicant...
Sep 25 15:09:38 kaiser dbus[646]: [system] Successfully activated service 'fi.w1.wpa_supplicant1'
Sep 25 15:09:38 kaiser systemd[1]: Started WPA supplicant.
Sep 25 15:09:38 kaiser wpa_supplicant[1149]: Successfully initialized wpa_supplicant
Sep 25 15:09:38 kaiser geoclue[1143]: Failed to connect to avahi service: Daemon not running
Sep 25 15:09:38 kaiser dbus[646]: [system] Successfully activated service 'org.freedesktop.GeoClue2'
Sep 25 15:09:38 kaiser systemd[1]: Started Location Lookup Service.
Sep 25 15:09:38 kaiser dbus[646]: [system] Activating via systemd: service name='org.freedesktop.ModemManager1' unit='dbus-org.freedesktop.ModemManager1.service'
Sep 25 15:09:38 kaiser systemd[1]: Starting Modem Manager...
Sep 25 15:09:38 kaiser ModemManager[1150]: <info>  ModemManager (version 1.6.2) starting in system bus...
Sep 25 15:09:38 kaiser ModemManager[1150]: <warn>  [plugin manager] could not load plugin '/nix/store/9cx4sihg9myvhklzbfaap3f9wkm5wc4z-ModemManager-1.6.2/lib/ModemManager/libmm-plugin-dell.so': /nix/store/9cx4sihg9myvhklzbfaap3f9wkm5wc4z-ModemManager-1.6.2/lib/ModemManager/libmm-plugin-dell.so: undefined symbol: mm_telit_get_band_flag
Sep 25 15:09:39 kaiser dbus[646]: [system] Successfully activated service 'org.freedesktop.ModemManager1'
Sep 25 15:09:39 kaiser systemd[1]: Started Modem Manager.
Sep 25 15:09:39 kaiser polkitd[705]: Registered Authentication Agent for unix-session:4 (system bus name :1.26 [/nix/store/y79lwhxnlj4dfvzcdvzhl2q7z62kcfj0-gnome-shell-3.26.0/bin/gnome-shell], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_GB.UTF-8)
Sep 25 15:09:39 kaiser .evolution-sour[1142]: e_module_load_all_in_directory: Error opening directory “/nix/store/bg7vilgw99i59hndlz8b04az6q0yr6yc-evolution-data-server-3.26.0/lib/evolution-data-server/credential-modules”: No such file or directory
Sep 25 15:09:40 kaiser dbus[646]: [system] Activating via systemd: service name='org.freedesktop.UDisks2' unit='udisks2.service'
Sep 25 15:09:40 kaiser systemd[1]: Starting Udisks2 service...
Sep 25 15:09:40 kaiser udisksd[1171]: udisks daemon version 2.1.6 starting
Sep 25 15:09:40 kaiser dbus[646]: [system] Successfully activated service 'org.freedesktop.UDisks2'
Sep 25 15:09:40 kaiser systemd[1]: Started Udisks2 service.
Sep 25 15:09:40 kaiser udisksd[1171]: Acquired the name org.freedesktop.UDisks2 on the system message bus
Sep 25 15:09:41 kaiser org.freedesktop.Telepathy.Client.Vino[997]: Unknown option --tube
Sep 25 15:09:41 kaiser org.freedesktop.Telepathy.Client.Vino[997]: Run 'vino-server --help' to see a full list of available command line options
Sep 25 15:09:41 kaiser .gnome-shell-wr[1101]: JS WARNING: [resource:///org/gnome/gjs/modules/tweener/tweener.js 540]: reference to undefined property "isSpecialProperty"
Sep 25 15:09:41 kaiser dbus[646]: [system] Activating via systemd: service name='org.freedesktop.PackageKit' unit='packagekit.service'
Sep 25 15:09:41 kaiser systemd[1]: Starting PackageKit Daemon...
Sep 25 15:09:41 kaiser ModemManager[1150]: <info>  Couldn't check support for device at '/sys/devices/pci0000:00/0000:00:03.0': not supported by any plugin
Sep 25 15:09:41 kaiser .gnome-shell-wr[1101]: No permission to trigger offline updates: Polkit.Error: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: Action org.freedesktop.packagekit.trigger-offline-update is not registered
Sep 25 15:09:41 kaiser PackageKit[1196]: daemon start
Sep 25 15:09:42 kaiser PackageKit[1196]: daemon quit
Sep 25 15:09:42 kaiser packagekitd[1196]: Failed to load the backend: opening module nix failed : /nix/store/y8lsrb1zbmz31ybjhy2fycl9njbc7xwz-packagekit-1.1.7/lib/packagekit-backend/libpk_backend_nix.so: cannot open shared object file: No such file or directory
Sep 25 15:09:42 kaiser systemd[1]: Started PackageKit Daemon.
Sep 25 15:09:43 kaiser .gnome-shell-wr[1101]: Unable to connect to ibus: Could not connect: Connection refused
Sep 25 15:09:50 kaiser .gsd-wacom-wrap[1197]: gsd_device_mapper_get: assertion 'screen != NULL' failed
Sep 25 15:09:50 kaiser .gsd-wacom-wrap[1197]: gsd_device_manager_get: assertion 'screen != NULL' failed
Sep 25 15:09:50 kaiser .gsd-wacom-wrap[1197]: invalid (NULL) pointer instance
Sep 25 15:09:50 kaiser .gsd-wacom-wrap[1197]: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
Sep 25 15:09:50 kaiser .gsd-wacom-wrap[1197]: invalid (NULL) pointer instance
Sep 25 15:09:50 kaiser .gsd-wacom-wrap[1197]: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
Sep 25 15:09:50 kaiser .gsd-wacom-wrap[1197]: gsd_device_manager_list_devices: assertion 'GSD_IS_DEVICE_MANAGER (manager)' failed
Sep 25 15:09:50 kaiser .gsd-rfkill-wra[1214]: Error setting up rfkill: Could not open RFKILL control device, please verify your installation
Sep 25 15:09:50 kaiser dbus[646]: [system] Activating via systemd: service name='org.freedesktop.hostname1' unit='dbus-org.freedesktop.hostname1.service'
Sep 25 15:09:50 kaiser systemd[1]: Starting Hostname Service...
Sep 25 15:09:50 kaiser dbus[646]: [system] Successfully activated service 'org.freedesktop.hostname1'
Sep 25 15:09:50 kaiser systemd[1]: Started Hostname Service.
Sep 25 15:09:53 kaiser .gsd-sharing-wr[1216]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Sep 25 15:09:53 kaiser .gsd-sharing-wr[1216]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Sep 25 15:09:53 kaiser .gsd-sharing-wr[1216]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Sep 25 15:09:53 kaiser .gsd-sharing-wr[1216]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Sep 25 15:09:54 kaiser dbus[646]: [system] Activating via systemd: service name='org.freedesktop.locale1' unit='dbus-org.freedesktop.locale1.service'
Sep 25 15:09:55 kaiser systemd[1]: Starting Locale Service...
Sep 25 15:09:55 kaiser dbus[646]: [system] Successfully activated service 'org.freedesktop.locale1'
Sep 25 15:09:55 kaiser systemd[1]: Started Locale Service.
Sep 25 15:09:55 kaiser dbus[646]: [system] Activating via systemd: service name='org.freedesktop.ColorManager' unit='colord.service'
Sep 25 15:09:55 kaiser systemd[1]: Starting Manage, Install and Generate Color Profiles...
Sep 25 15:09:55 kaiser gnome-session-binary[1026]: Entering running state
Sep 25 15:09:55 kaiser colord[1316]: failed to get edid data: EDID length is too small
Sep 25 15:09:56 kaiser systemd[1]: Started Manage, Install and Generate Color Profiles.
Sep 25 15:10:02 kaiser tracker-store.desktop[1321]: (uint32 1,)
Sep 25 15:10:06 kaiser dbus[646]: [system] Failed to activate service 'org.freedesktop.PackageKit': timed out
Sep 25 15:10:08 kaiser .gnome-software[1320]: Failed to create permission org.freedesktop.packagekit.trigger-offline-update: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: Action org.freedesktop.packagekit.trigger-offline-update is not registered
Sep 25 15:10:09 kaiser .gnome-software[1320]: Failed to create permission org.freedesktop.packagekit.system-network-proxy-configure: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: Action org.freedesktop.packagekit.system-network-proxy-configure is not registered
Sep 25 15:10:18 kaiser .gsd-xsettings-[1199]: Failed to get current display configuration state: Timeout was reached
Sep 25 15:10:20 kaiser dbus[646]: [system] Failed to activate service 'org.freedesktop.ColorManager': timed out
Sep 25 15:10:20 kaiser .gsd-color-wrap[1206]: failed to connect to colord: Error calling StartServiceByName for org.freedesktop.ColorManager: Timeout was reached

```
