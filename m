From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Fri, 22 Sep 2017 11:32:13 +0000
Message-ID: <29392.c331422918@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-331422918
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With lightdm, the logs point towards the `libgnome-shell.so` mislocation, that is similar issue to the [Polari one](https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-329999871).
```
Sep 22 13:16:36 kaiser .gnome-shell-wr[1544]: Failed to load shared library '/nix/store/y01vck4bwkazbyqm58q2qx6sajk661sk-gnome-shell-3.26.0/lib/libgnome-shell.so' referenced by the typelib: /nix/store/y01vck4bwkazbyqm58q2qx6sajk661sk-gnome-shell-3.26.0/lib/libgnome-shell.so: cannot open shared object file: No such file or directory
Sep 22 13:16:36 kaiser .gnome-shell-wr[1544]: JS ERROR: Error: Unsupported type void, deriving from fundamental void
                                              init@resource:///org/gnome/shell/ui/environment.js:84:5
                                              @<main>:1:1
Sep 22 13:16:36 kaiser .gnome-shell-wr[1544]: Execution of main.js threw exception: JS_EvaluateScript() failed
```
Full log
```
Sep 22 13:16:30 kaiser systemd[1]: session-c1.scope: Killing process 864 (lightdm) with signal SIGTERM.
Sep 22 13:16:30 kaiser systemd[1]: session-c1.scope: Killing process 872 (.lightdm-gtk-gr) with signal SIGTERM.
Sep 22 13:16:30 kaiser systemd[1]: Stopping Session c1 of user lightdm.
Sep 22 13:16:30 kaiser lightdm[864]: pam_unix(lightdm-greeter:session): session closed for user lightdm
Sep 22 13:16:30 kaiser systemd[1]: Stopped Session c1 of user lightdm.
Sep 22 13:16:30 kaiser systemd-logind[666]: Removed session c1.
Sep 22 13:16:30 kaiser systemd[1]: Stopping User Manager for UID 78...
Sep 22 13:16:30 kaiser lightdm[704]: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
Sep 22 13:16:30 kaiser lightdm[880]: pam_unix(lightdm:session): session opened for user jtojnar by (uid=0)
Sep 22 13:16:30 kaiser systemd[1]: Started Session 4 of user jtojnar.
Sep 22 13:16:30 kaiser systemd-logind[666]: New session 4 of user jtojnar.
Sep 22 13:16:30 kaiser systemd[867]: Stopped target Default.
Sep 22 13:16:30 kaiser systemd[867]: Stopped target Basic System.
Sep 22 13:16:30 kaiser systemd[867]: Stopped target Sockets.
Sep 22 13:16:30 kaiser systemd[867]: Closed Sound System.
Sep 22 13:16:30 kaiser systemd[867]: Stopped target Paths.
Sep 22 13:16:30 kaiser systemd[867]: Reached target Shutdown.
Sep 22 13:16:30 kaiser systemd[867]: Starting Exit the Session...
Sep 22 13:16:30 kaiser systemd[867]: Stopped target Timers.
Sep 22 13:16:30 kaiser systemd[867]: Received SIGRTMIN+24 from PID 1422 (kill).
Sep 22 13:16:30 kaiser systemd[1]: Stopped User Manager for UID 78.
Sep 22 13:16:30 kaiser systemd[1]: Removed slice User Slice of lightdm.
Sep 22 13:16:30 kaiser dbus[659]: [system] Activating via systemd: service name='org.freedesktop.RealtimeKit1' unit='rtkit-daemon.service'
Sep 22 13:16:30 kaiser systemd[1]: Starting RealtimeKit Scheduling Policy Service...
Sep 22 13:16:30 kaiser dbus[659]: [system] Successfully activated service 'org.freedesktop.RealtimeKit1'
Sep 22 13:16:30 kaiser rtkit-daemon[1452]: Successfully called chroot.
Sep 22 13:16:30 kaiser rtkit-daemon[1452]: Successfully dropped privileges.
Sep 22 13:16:30 kaiser rtkit-daemon[1452]: Successfully limited resources.
Sep 22 13:16:30 kaiser rtkit-daemon[1452]: Running.
Sep 22 13:16:30 kaiser rtkit-daemon[1452]: Watchdog thread running.
Sep 22 13:16:30 kaiser rtkit-daemon[1452]: Canary thread running.
Sep 22 13:16:30 kaiser systemd[1]: Started RealtimeKit Scheduling Policy Service.
Sep 22 13:16:30 kaiser rtkit-daemon[1452]: Successfully made thread 1451 of process 1451 (/nix/store/rn2ci04f13qka4w37aidbprr1af58d99-pulseaudio-11.0/bin/pulseaudio) owned by 'jtojnar' high priority at nice level -11.
Sep 22 13:16:30 kaiser rtkit-daemon[1452]: Supervising 1 threads of 1 processes of 1 users.
Sep 22 13:16:31 kaiser dbus[659]: [system] Activating via systemd: service name='org.bluez' unit='dbus-org.bluez.service'
Sep 22 13:16:31 kaiser systemd[897]: Starting Sound Service...
Sep 22 13:16:31 kaiser pulseaudio[1451]: bind(): Address already in use
Sep 22 13:16:31 kaiser pulseaudio[1451]: Failed to load module "module-native-protocol-unix" (argument: ""): initialization failed.
Sep 22 13:16:31 kaiser pulseaudio[1451]: Module load failed.
Sep 22 13:16:31 kaiser pulseaudio[1451]: Failed to initialize daemon.
Sep 22 13:16:31 kaiser xsession[1423]: E: [pulseaudio] main.c: Daemon startup failed.
Sep 22 13:16:31 kaiser rtkit-daemon[1452]: Successfully made thread 1455 of process 1455 (/nix/store/rn2ci04f13qka4w37aidbprr1af58d99-pulseaudio-11.0/bin/pulseaudio) owned by 'jtojnar' high priority at nice level -11.
Sep 22 13:16:31 kaiser rtkit-daemon[1452]: Supervising 1 threads of 1 processes of 1 users.
Sep 22 13:16:31 kaiser pulseaudio[1455]: E: [pulseaudio] module-jackdbus-detect.c: Unable to contact D-Bus session bus: org.freedesktop.DBus.Error.NotSupported: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
Sep 22 13:16:31 kaiser pulseaudio[1455]: E: [pulseaudio] module.c: Failed to load module "module-jackdbus-detect" (argument: "channels=2"): initialization failed.
Sep 22 13:16:31 kaiser dbus[659]: [system] Activating via systemd: service name='org.freedesktop.hostname1' unit='dbus-org.freedesktop.hostname1.service'
Sep 22 13:16:31 kaiser systemd[1]: Starting Hostname Service...
Sep 22 13:16:31 kaiser pulseaudio[1455]: E: [pulseaudio] main.c: Module load failed.
Sep 22 13:16:31 kaiser pulseaudio[1455]: W: [pulseaudio] server-lookup.c: Unable to contact D-Bus: org.freedesktop.DBus.Error.NotSupported: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
Sep 22 13:16:31 kaiser pulseaudio[1455]: W: [pulseaudio] main.c: Unable to contact D-Bus: org.freedesktop.DBus.Error.NotSupported: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
Sep 22 13:16:31 kaiser systemd[897]: Started Sound Service.
Sep 22 13:16:31 kaiser dbus[659]: [system] Successfully activated service 'org.freedesktop.hostname1'
Sep 22 13:16:31 kaiser systemd[1]: Started Hostname Service.
Sep 22 13:16:31 kaiser xsession[1423]: 28
Sep 22 13:16:31 kaiser systemd[897]: Reached target Current graphical user session.
Sep 22 13:16:31 kaiser xsession[1423]: /nix/store/qb1ln8c1f9hnjk7v9yzdiba5cmra1mjk-xsession: Window manager 'gnome3' not found.
Sep 22 13:16:31 kaiser xsession[1423]: dbus-update-activation-environment: warning: error sending to systemd: org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Sep 22 13:16:32 kaiser kernel: fuse init (API version 7.26)
Sep 22 13:16:32 kaiser systemd[1]: Mounting FUSE Control File System...
Sep 22 13:16:32 kaiser systemd[1]: Mounted FUSE Control File System.
Sep 22 13:16:33 kaiser org.a11y.Bus[1437]: Activating service name='org.a11y.atspi.Registry'
Sep 22 13:16:33 kaiser org.a11y.Bus[1437]: Successfully activated service 'org.a11y.atspi.Registry'
Sep 22 13:16:33 kaiser org.a11y.atspi.Registry[1508]: SpiRegistry daemon is running with well-known name - org.a11y.atspi.Registry
Sep 22 13:16:34 kaiser gnome-keyring-daemon[1533]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Sep 22 13:16:34 kaiser gnome-keyring-daemon[1532]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Sep 22 13:16:34 kaiser .gnome-keyring-[1533]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Sep 22 13:16:34 kaiser .gnome-keyring-[1532]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Sep 22 13:16:34 kaiser gnome-keyring-daemon[1534]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Sep 22 13:16:34 kaiser .gnome-keyring-[1534]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Sep 22 13:16:34 kaiser gnome-keyring-ssh.desktop[1530]: SSH_AUTH_SOCK=/run/user/1000/keyring/ssh
Sep 22 13:16:34 kaiser gnome-keyring-pkcs11.desktop[1528]: SSH_AUTH_SOCK=/run/user/1000/keyring/ssh
Sep 22 13:16:34 kaiser gnome-keyring-secrets.desktop[1531]: SSH_AUTH_SOCK=/run/user/1000/keyring/ssh
Sep 22 13:16:36 kaiser dbus[659]: [system] Activating via systemd: service name='org.freedesktop.UPower' unit='upower.service'
Sep 22 13:16:36 kaiser systemd[1]: Starting Power Management Daemon...
Sep 22 13:16:36 kaiser dbus[659]: [system] Successfully activated service 'org.freedesktop.UPower'
Sep 22 13:16:36 kaiser systemd[1]: Started Power Management Daemon.
Sep 22 13:16:36 kaiser .gnome-shell-wr[1544]: Failed to load shared library '/nix/store/y01vck4bwkazbyqm58q2qx6sajk661sk-gnome-shell-3.26.0/lib/libgnome-shell.so' referenced by the typelib: /nix/store/y01vck4bwkazbyqm58q2qx6sajk661sk-gnome-shell-3.26.0/lib/libgnome-shell.so: cannot open shared object file: No such file or directory
Sep 22 13:16:36 kaiser .gnome-shell-wr[1544]: JS ERROR: Error: Unsupported type void, deriving from fundamental void
                                              init@resource:///org/gnome/shell/ui/environment.js:84:5
                                              @<main>:1:1
Sep 22 13:16:36 kaiser .gnome-shell-wr[1544]: Execution of main.js threw exception: JS_EvaluateScript() failed
Sep 22 13:16:37 kaiser gnome-session[1469]: gnome-session-binary[1469]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
Sep 22 13:16:37 kaiser gnome-session-binary[1469]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
Sep 22 13:16:38 kaiser .gnome-shell-wr[1564]: Failed to load shared library '/nix/store/y01vck4bwkazbyqm58q2qx6sajk661sk-gnome-shell-3.26.0/lib/libgnome-shell.so' referenced by the typelib: /nix/store/y01vck4bwkazbyqm58q2qx6sajk661sk-gnome-shell-3.26.0/lib/libgnome-shell.so: cannot open shared object file: No such file or directory
Sep 22 13:16:38 kaiser .gnome-shell-wr[1564]: JS ERROR: Error: Unsupported type void, deriving from fundamental void
                                              init@resource:///org/gnome/shell/ui/environment.js:84:5
                                              @<main>:1:1
Sep 22 13:16:38 kaiser .gnome-shell-wr[1564]: Execution of main.js threw exception: JS_EvaluateScript() failed
Sep 22 13:16:38 kaiser gnome-session[1469]: gnome-session-binary[1469]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
Sep 22 13:16:38 kaiser gnome-session-binary[1469]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
Sep 22 13:16:38 kaiser gnome-session[1469]: gnome-session-binary[1469]: WARNING: App 'org.gnome.Shell.desktop' respawning too quickly
Sep 22 13:16:38 kaiser gnome-session-binary[1469]: WARNING: App 'org.gnome.Shell.desktop' respawning too quickly
Sep 22 13:16:38 kaiser gnome-session-binary[1469]: Unrecoverable failure in required component org.gnome.Shell.desktop
Sep 22 13:16:40 kaiser gnome-session-f[1577]: Cannot open display: 
Sep 22 13:16:41 kaiser .gsd-wacom-wrap[1578]: gsd_device_mapper_get: assertion 'screen != NULL' failed
Sep 22 13:16:41 kaiser .gsd-wacom-wrap[1578]: gsd_device_manager_get: assertion 'screen != NULL' failed
Sep 22 13:16:41 kaiser .gsd-wacom-wrap[1578]: invalid (NULL) pointer instance
Sep 22 13:16:41 kaiser .gsd-wacom-wrap[1578]: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
Sep 22 13:16:41 kaiser .gsd-wacom-wrap[1578]: invalid (NULL) pointer instance
Sep 22 13:16:41 kaiser .gsd-wacom-wrap[1578]: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
Sep 22 13:16:41 kaiser .gsd-wacom-wrap[1578]: gsd_device_manager_list_devices: assertion 'GSD_IS_DEVICE_MANAGER (manager)' failed
Sep 22 13:16:42 kaiser .gsd-rfkill-wra[1595]: Error setting up rfkill: Could not open RFKILL control device, please verify your installation
Sep 22 13:16:43 kaiser .gsd-sharing-wr[1597]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Sep 22 13:16:43 kaiser .gsd-sharing-wr[1597]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Sep 22 13:16:43 kaiser .gsd-sharing-wr[1597]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Sep 22 13:16:43 kaiser .gsd-sharing-wr[1597]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Sep 22 13:16:44 kaiser .gsd-xsettings-[1579]: Failed to get current display configuration state: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Name "org.gnome.Mutter.DisplayConfig" does not exist
Sep 22 13:16:46 kaiser dbus[659]: [system] Activating via systemd: service name='org.freedesktop.locale1' unit='dbus-org.freedesktop.locale1.service'
Sep 22 13:16:46 kaiser systemd[1]: Starting Locale Service...
Sep 22 13:16:46 kaiser dbus[659]: [system] Successfully activated service 'org.freedesktop.locale1'
Sep 22 13:16:46 kaiser systemd[1]: Started Locale Service.
Sep 22 13:16:46 kaiser dbus[659]: [system] Activating via systemd: service name='org.freedesktop.ColorManager' unit='colord.service'
Sep 22 13:16:46 kaiser systemd[1]: Starting Manage, Install and Generate Color Profiles...
Sep 22 13:16:46 kaiser gnome-session-binary[1469]: Entering running state
Sep 22 13:16:46 kaiser colord[1678]: CdMain: failed to load mapping database: Can't open database: unable to open database file
Sep 22 13:16:46 kaiser systemd[1]: colord.service: Main process exited, code=exited, status=1/FAILURE
Sep 22 13:16:46 kaiser systemd[1]: Failed to start Manage, Install and Generate Color Profiles.
Sep 22 13:16:46 kaiser systemd[1]: colord.service: Unit entered failed state.
Sep 22 13:16:46 kaiser systemd[1]: colord.service: Failed with result 'exit-code'.
Sep 22 13:16:47 kaiser dbus[659]: [system] Activating via systemd: service name='org.freedesktop.UDisks2' unit='udisks2.service'
Sep 22 13:16:47 kaiser systemd[1]: Starting Udisks2 service...
Sep 22 13:16:47 kaiser udisksd[1690]: udisks daemon version 2.1.6 starting
Sep 22 13:16:47 kaiser dbus[659]: [system] Successfully activated service 'org.freedesktop.UDisks2'
Sep 22 13:16:47 kaiser systemd[1]: Started Udisks2 service.
Sep 22 13:16:47 kaiser udisksd[1690]: Acquired the name org.freedesktop.UDisks2 on the system message bus
Sep 22 13:16:49 kaiser tracker-store.desktop[1679]: (uint32 1,)
Sep 22 13:16:50 kaiser .gnome-software[1674]: Failed to create permission org.freedesktop.packagekit.trigger-offline-update: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: Action org.freedesktop.packagekit.trigger-offline-update is not registered
Sep 22 13:16:50 kaiser .gnome-software[1674]: Failed to create permission org.freedesktop.packagekit.system-network-proxy-configure: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: Action org.freedesktop.packagekit.system-network-proxy-configure is not registered
Sep 22 13:16:50 kaiser .gnome-software[1674]: shell-extensions did not set error for gs_plugin_setup
Sep 22 13:16:51 kaiser .gnome-software[1674]: plugin appstream took 1.2 seconds to do setup
Sep 22 13:16:51 kaiser .gnome-software[1674]: enabled plugins: systemd-updates, packagekit-offline, packagekit, os-release, packagekit-local, packagekit-proxy, packagekit-refresh, shell-extensions, desktop-categories, packagekit-upgrade, appstream, generic-updates, hardcoded-popular, hardcoded-blacklist, odrs, steam, desktop-menu-path, epiphany, rewrite-resource, packagekit-refine, hardcoded-featured, icons, provenance, packagekit-history, provenance-license, key-colors, key-colors-metadata
Sep 22 13:16:51 kaiser .gnome-software[1674]: disabled plugins: fedora-pkgdb-collections, ubuntuone, ostree, fedora-tagger-usage, repos, dpkg, dummy, fwupd
Sep 22 13:16:51 kaiser .gnome-software[1674]: running get-updates-historical with timeout=60 on plugin=packagekit-offline
Sep 22 13:16:54 kaiser .evolution-sour[1721]: e_module_load_all_in_directory: Error opening directory “/nix/store/sgn4cx9l126dwc7s7myqid4dvm09z341-evolution-data-server-3.26.0/lib/evolution-data-server/credential-modules”: No such file or directory
Sep 22 13:16:56 kaiser dbus[659]: [system] Failed to activate service 'org.bluez': timed out
Sep 22 13:16:56 kaiser pulseaudio[1455]: E: [pulseaudio] bluez5-util.c: GetManagedObjects() failed: org.freedesktop.DBus.Error.TimedOut: Failed to activate service 'org.bluez': timed out
Sep 22 13:16:56 kaiser pulseaudio[1455]: E: [pulseaudio] bluez4-util.c: org.bluez.Manager.GetProperties() failed: org.freedesktop.DBus.Error.TimedOut: Failed to activate service 'org.bluez': timed out
Sep 22 13:17:11 kaiser dbus[659]: [system] Failed to activate service 'org.freedesktop.ColorManager': timed out
Sep 22 13:17:11 kaiser .gsd-color-wrap[1587]: failed to connect to colord: Error calling StartServiceByName for org.freedesktop.ColorManager: Timeout was reached
Sep 22 13:17:27 kaiser .evolution-cale[1741]: book_client_connected_cb: Unable to connect to “Personal”: Error calling StartServiceByName for org.gnome.evolution.dataserver.AddressBook9: Timeout was reached
Sep 22 13:17:46 kaiser .gsd-housekeepi[1589]: failed to send disk space notification
Sep 22 13:17:51 kaiser dbus[659]: [system] Activating via systemd: service name='org.freedesktop.PackageKit' unit='packagekit.service'
Sep 22 13:17:51 kaiser systemd[1]: Starting PackageKit Daemon...
Sep 22 13:17:51 kaiser .gnome-software[1674]: running get-distro-updates with refine-flags=require-setup-action with timeout=60 on plugin=appstream took 158ms
Sep 22 13:17:51 kaiser PackageKit[1796]: daemon start
Sep 22 13:17:52 kaiser PackageKit[1796]: daemon quit
Sep 22 13:17:52 kaiser packagekitd[1796]: Failed to load the backend: opening module nix failed : /nix/store/x9gvrzjckvrrsmc2r3x9bh4kwggygqxa-packagekit-1.1.7/lib/packagekit-backend/libpk_backend_nix.so: cannot open shared object file: No such file or directory
Sep 22 13:17:52 kaiser systemd[1]: Started PackageKit Daemon.
Sep 22 13:18:16 kaiser dbus[659]: [system] Failed to activate service 'org.freedesktop.PackageKit': timed out
Sep 22 13:18:16 kaiser .gnome-software[1674]: failed to refresh the cache: failed to get updates for refresh: Error calling StartServiceByName for org.freedesktop.PackageKit: Timeout was reached
```
