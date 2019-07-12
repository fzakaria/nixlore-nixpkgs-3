From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon keyboard input (mostly) ignored
Date: Fri, 12 Jul 2019 06:02:49 +0000
Message-ID: <64641.c510758198@nixpkgs.nixlore.dev>
In-Reply-To: <64641@nixpkgs.nixlore.dev>
References: <64641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64641#issuecomment-510758198
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've reproduced on a fresh install (was switching from SeaBIOS -> EFI and back on a Chromebook... an all-day affair, apparently).

There's something interesting in the journal:
```
Jul 12 05:50:30 pixie kernel: traps: .gala-wrapped[1207] trap int3 ip:7fe738532423 sp:7ffc7002c430 error:0 in libglib-2.0.so.0.5800.2[7fe7384ea000+9d000]
Jul 12 05:50:30 pixie gnome-session-binary[930]: WARNING: Application 'gala.desktop' killed by signal 5
Jul 12 05:50:30 pixie gnome-session[930]: gnome-session-binary[930]: WARNING: Application 'gala.desktop' killed by signal 5
```
full journalctl output starting after lightdm exit
```
-- Logs begin at Fri 2019-07-12 05:37:23 UTC, end at Fri 2019-07-12 05:59:40 UTC. --
Jul 12 05:50:27 pixie systemd[1]: session-c1.scope: Killing process 885 (lightdm) with signal SIGTERM.
Jul 12 05:50:27 pixie systemd[1]: session-c1.scope: Killing process 894 (.lightdm-gtk-gr) with signal SIGTERM.
Jul 12 05:50:27 pixie systemd[1]: session-c1.scope: Killing process 900 (dbus-launch) with signal SIGTERM.
Jul 12 05:50:27 pixie systemd[1]: session-c1.scope: Killing process 901 (dbus-daemon) with signal SIGTERM.
Jul 12 05:50:27 pixie systemd[1]: session-c1.scope: Killing process 903 (at-spi-bus-laun) with signal SIGTERM.
Jul 12 05:50:27 pixie systemd[1]: session-c1.scope: Killing process 907 (dbus-daemon) with signal SIGTERM.
Jul 12 05:50:27 pixie systemd[1]: session-c1.scope: Killing process 909 (at-spi2-registr) with signal SIGTERM.
Jul 12 05:50:27 pixie systemd[1]: Stopping Session c1 of user lightdm.
Jul 12 05:50:27 pixie lightdm[885]: pam_unix(lightdm-greeter:session): session closed for user lightdm
Jul 12 05:50:27 pixie lightdm[917]: pam_unix(lightdm:session): session opened for user jlong by (uid=0)
Jul 12 05:50:27 pixie kernel: IPv6: ADDRCONF(NETDEV_UP): wlp1s0: link is not ready
Jul 12 05:50:27 pixie systemd[1]: Created slice user-1000.slice.
Jul 12 05:50:27 pixie systemd[1]: Started /run/user/1000 mount wrapper.
Jul 12 05:50:27 pixie systemd[1]: Starting User Manager for UID 1000...
Jul 12 05:50:27 pixie systemd-logind[775]: New session 2 of user jlong.
Jul 12 05:50:27 pixie systemd[925]: pam_unix(systemd-user:session): session opened for user jlong by (uid=0)
Jul 12 05:50:27 pixie NetworkManager[753]: <warn>  [1562910627.4406] device (wlp1s0): No agents were available for this request.
Jul 12 05:50:27 pixie NetworkManager[753]: <warn>  [1562910627.4416] device (wlp1s0): Activation: failed for connection 'StreamlineModerne'
Jul 12 05:50:27 pixie kernel: IPv6: ADDRCONF(NETDEV_UP): wlp1s0: link is not ready
Jul 12 05:50:27 pixie systemd[1]: Started Session 2 of user jlong.
Jul 12 05:50:27 pixie kernel: IPv6: ADDRCONF(NETDEV_UP): wlp1s0: link is not ready
Jul 12 05:50:27 pixie wpa_supplicant[869]: wlp1s0: Reject scan trigger since one is already pending
Jul 12 05:50:27 pixie systemd[925]: Listening on Sound System.
Jul 12 05:50:27 pixie systemd[925]: Reached target Timers.
Jul 12 05:50:27 pixie systemd[925]: Reached target Paths.
Jul 12 05:50:27 pixie systemd[925]: Reached target Sockets.
Jul 12 05:50:27 pixie systemd[925]: Reached target Basic System.
Jul 12 05:50:27 pixie systemd[925]: Reached target Default.
Jul 12 05:50:27 pixie systemd[925]: Startup finished in 31ms.
Jul 12 05:50:27 pixie systemd[1]: Started User Manager for UID 1000.
Jul 12 05:50:27 pixie systemd[925]: Starting Sound Service...
Jul 12 05:50:27 pixie dbus-daemon[738]: [system] Activating via systemd: service name='org.freedesktop.RealtimeKit1' unit='rtkit-daemon.service' requested by ':1.28' (uid=1000 pid=969 comm="/nix/store/6dn24vnsylvgcr4sv9agcbbdcbv0w27g-pulsea")
Jul 12 05:50:27 pixie systemd[1]: Starting RealtimeKit Scheduling Policy Service...
Jul 12 05:50:27 pixie dbus-daemon[738]: [system] Successfully activated service 'org.freedesktop.RealtimeKit1'
Jul 12 05:50:27 pixie systemd[1]: Started RealtimeKit Scheduling Policy Service.
Jul 12 05:50:27 pixie rtkit-daemon[970]: Successfully called chroot.
Jul 12 05:50:27 pixie rtkit-daemon[970]: Successfully dropped privileges.
Jul 12 05:50:27 pixie rtkit-daemon[970]: Successfully limited resources.
Jul 12 05:50:27 pixie rtkit-daemon[970]: Running.
Jul 12 05:50:27 pixie rtkit-daemon[970]: Canary thread running.
Jul 12 05:50:27 pixie rtkit-daemon[970]: Watchdog thread running.
Jul 12 05:50:27 pixie rtkit-daemon[970]: Successfully made thread 969 of process 969 (/nix/store/6dn24vnsylvgcr4sv9agcbbdcbv0w27g-pulseaudio-12.2/bin/pulseaudio) owned by 'jlong' high priority at nice level -11.
Jul 12 05:50:27 pixie rtkit-daemon[970]: Supervising 1 threads of 1 processes of 1 users.
Jul 12 05:50:27 pixie kernel: nau8825 i2c-10508825:00: No 'mclk' clock found, assume MCLK is managed externally
Jul 12 05:50:27 pixie kernel: nau8825 i2c-10508825:00: No 'mclk' clock found, assume MCLK is managed externally
Jul 12 05:50:27 pixie kernel: nau8825 i2c-10508825:00: Disable clock for power saving when no headset connected
Jul 12 05:50:28 pixie kernel: nau8825 i2c-10508825:00: No 'mclk' clock found, assume MCLK is managed externally
Jul 12 05:50:28 pixie kernel: nau8825 i2c-10508825:00: No 'mclk' clock found, assume MCLK is managed externally
Jul 12 05:50:28 pixie rtkit-daemon[970]: Supervising 1 threads of 1 processes of 1 users.
Jul 12 05:50:28 pixie rtkit-daemon[970]: Successfully made thread 973 of process 969 (/nix/store/6dn24vnsylvgcr4sv9agcbbdcbv0w27g-pulseaudio-12.2/bin/pulseaudio) owned by 'jlong' RT at priority 5.
Jul 12 05:50:28 pixie rtkit-daemon[970]: Supervising 2 threads of 1 processes of 1 users.
Jul 12 05:50:28 pixie rtkit-daemon[970]: Supervising 2 threads of 1 processes of 1 users.
Jul 12 05:50:28 pixie rtkit-daemon[970]: Successfully made thread 974 of process 969 (/nix/store/6dn24vnsylvgcr4sv9agcbbdcbv0w27g-pulseaudio-12.2/bin/pulseaudio) owned by 'jlong' RT at priority 5.
Jul 12 05:50:28 pixie rtkit-daemon[970]: Supervising 3 threads of 1 processes of 1 users.
Jul 12 05:50:28 pixie pulseaudio[969]: E: [pulseaudio] module-jackdbus-detect.c: Unable to contact D-Bus session bus: org.freedesktop.DBus.Error.NotSupported: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
Jul 12 05:50:28 pixie pulseaudio[969]: E: [pulseaudio] module.c: Failed to load module "module-jackdbus-detect" (argument: "channels=2"): initialization failed.
Jul 12 05:50:28 pixie pulseaudio[969]: W: [pulseaudio] server-lookup.c: Unable to contact D-Bus: org.freedesktop.DBus.Error.NotSupported: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
Jul 12 05:50:28 pixie pulseaudio[969]: W: [pulseaudio] main.c: Unable to contact D-Bus: org.freedesktop.DBus.Error.NotSupported: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
Jul 12 05:50:28 pixie systemd[925]: Started Sound Service.
Jul 12 05:50:28 pixie bluetoothd[720]: Endpoint registered: sender=:1.32 path=/MediaEndpoint/A2DPSource
Jul 12 05:50:28 pixie bluetoothd[720]: Endpoint registered: sender=:1.32 path=/MediaEndpoint/A2DPSink
Jul 12 05:50:28 pixie pulseaudio[969]: E: [pulseaudio] bluez4-util.c: org.bluez.Manager.GetProperties() failed: org.freedesktop.DBus.Error.UnknownMethod: Method "GetProperties" with signature "" on interface "org.bluez.Manager" doesn't exist
Jul 12 05:50:28 pixie pulseaudio[969]: E: [pulseaudio] backend-ofono.c: Failed to register as a handsfree audio agent with ofono: org.freedesktop.DBus.Error.ServiceUnknown: The name org.ofono was not provided by any .service files
Jul 12 05:50:28 pixie xsession[930]: 26
Jul 12 05:50:28 pixie kernel: Bluetooth: RFCOMM TTY layer initialized
Jul 12 05:50:28 pixie kernel: Bluetooth: RFCOMM socket layer initialized
Jul 12 05:50:28 pixie kernel: Bluetooth: RFCOMM ver 1.11
Jul 12 05:50:28 pixie systemd[925]: Reached target Current graphical user session.
Jul 12 05:50:28 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.gtk.vfs.Daemon' requested by ':1.0' (uid=1000 pid=989 comm="/nix/store/v0ms594gk2c10c9blgwvdjwcj7nsf1y9-glib-2")
Jul 12 05:50:28 pixie dbus-daemon[944]: [session uid=1000 pid=942] Successfully activated service 'org.gtk.vfs.Daemon'
Jul 12 05:50:28 pixie kernel: fuse init (API version 7.27)
Jul 12 05:50:28 pixie systemd[1]: Mounting FUSE Control File System...
Jul 12 05:50:28 pixie systemd[1]: Mounted FUSE Control File System.
Jul 12 05:50:28 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.a11y.Bus' requested by ':1.4' (uid=1000 pid=1016 comm="/nix/store/8aqc08kmvvlmf6cv5fccj9w5y530zq0s-gnome-")
Jul 12 05:50:28 pixie dbus-daemon[944]: [session uid=1000 pid=942] Successfully activated service 'org.a11y.Bus'
Jul 12 05:50:28 pixie org.a11y.Bus[944]: dbus-daemon[1023]: Activating service name='org.a11y.atspi.Registry' requested by ':1.0' (uid=1000 pid=1016 comm="/nix/store/8aqc08kmvvlmf6cv5fccj9w5y530zq0s-gnome-")
Jul 12 05:50:28 pixie org.a11y.Bus[944]: dbus-daemon[1023]: Successfully activated service 'org.a11y.atspi.Registry'
Jul 12 05:50:28 pixie org.a11y.Bus[944]: SpiRegistry daemon is running with well-known name - org.a11y.atspi.Registry
Jul 12 05:50:28 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.freedesktop.systemd1' requested by ':1.3' (uid=1000 pid=930 comm="/nix/store/8aqc08kmvvlmf6cv5fccj9w5y530zq0s-gnome-")
Jul 12 05:50:28 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jul 12 05:50:28 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.freedesktop.systemd1' requested by ':1.3' (uid=1000 pid=930 comm="/nix/store/8aqc08kmvvlmf6cv5fccj9w5y530zq0s-gnome-")
Jul 12 05:50:28 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jul 12 05:50:28 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.freedesktop.systemd1' requested by ':1.3' (uid=1000 pid=930 comm="/nix/store/8aqc08kmvvlmf6cv5fccj9w5y530zq0s-gnome-")
Jul 12 05:50:28 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jul 12 05:50:28 pixie gnome-session[930]: gnome-session-binary[930]: WARNING: Could not parse desktop file orca-autostart-pantheon.desktop or it references a not found TryExec binary
Jul 12 05:50:28 pixie gnome-session-binary[930]: WARNING: Could not parse desktop file orca-autostart-pantheon.desktop or it references a not found TryExec binary
Jul 12 05:50:28 pixie default-elementary-dockitems-pantheon.desktop[1038]: Instantiating default Plank Dockitems...
Jul 12 05:50:28 pixie gnome-keyring-pkcs11-pantheon.desktop[1044]: gnome-keyring-daemon: insufficient process capabilities, insecure memory might get used
Jul 12 05:50:28 pixie gnome-keyring-secrets-pantheon.desktop[1042]: gnome-keyring-daemon: insufficient process capabilities, insecure memory might get used
Jul 12 05:50:28 pixie gnome-keyring-ssh-pantheon.desktop[1043]: gnome-keyring-daemon: insufficient process capabilities, insecure memory might get used
Jul 12 05:50:28 pixie gnome-keyring-daemon[1045]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Jul 12 05:50:28 pixie gnome-keyring-daemon[1047]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Jul 12 05:50:28 pixie .gnome-keyring-[1045]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Jul 12 05:50:28 pixie gnome-keyring-daemon[1046]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Jul 12 05:50:28 pixie .gnome-keyring-[1047]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Jul 12 05:50:28 pixie .gnome-keyring-[1046]: couldn't access control socket: /run/user/1000/keyring/control: No such file or directory
Jul 12 05:50:28 pixie gnome-keyring-ssh-pantheon.desktop[1043]: SSH_AUTH_SOCK=/run/user/1000/keyring/ssh
Jul 12 05:50:28 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.freedesktop.systemd1' requested by ':1.3' (uid=1000 pid=930 comm="/nix/store/8aqc08kmvvlmf6cv5fccj9w5y530zq0s-gnome-")
Jul 12 05:50:28 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jul 12 05:50:28 pixie cupsd[809]: Expiring subscriptions...
Jul 12 05:50:28 pixie cupsd[809]: REQUEST localhost - - "POST / HTTP/1.1" 200 361 Create-Printer-Subscriptions successful-ok
Jul 12 05:50:28 pixie kernel: rfkill: input handler disabled
Jul 12 05:50:28 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.freedesktop.systemd1' requested by ':1.14' (uid=1000 pid=1058 comm="/nix/store/symdfd6vaa2dp2qj3j3x6xgvg0v360al-elemen")
Jul 12 05:50:28 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jul 12 05:50:28 pixie .gsd-sharing-wr[1058]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jul 12 05:50:28 pixie .gsd-sharing-wr[1058]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jul 12 05:50:28 pixie .gsd-sharing-wr[1058]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jul 12 05:50:28 pixie .gsd-sharing-wr[1058]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jul 12 05:50:29 pixie .gsd-xsettings-[1077]: Failed to get current display configuration state: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Name "org.gnome.Mutter.DisplayConfig" does not exist
Jul 12 05:50:29 pixie dbus-daemon[738]: [system] Activating via systemd: service name='org.freedesktop.UPower' unit='upower.service' requested by ':1.41' (uid=1000 pid=1089 comm="/nix/store/symdfd6vaa2dp2qj3j3x6xgvg0v360al-elemen")
Jul 12 05:50:29 pixie systemd[1]: Starting Power Management Daemon...
Jul 12 05:50:29 pixie dbus-daemon[738]: [system] Activating via systemd: service name='org.freedesktop.locale1' unit='dbus-org.freedesktop.locale1.service' requested by ':1.43' (uid=1000 pid=1092 comm="/nix/store/symdfd6vaa2dp2qj3j3x6xgvg0v360al-elemen")
Jul 12 05:50:29 pixie systemd[1]: Starting Locale Service...
Jul 12 05:50:29 pixie dbus-daemon[738]: [system] Activating via systemd: service name='org.freedesktop.ColorManager' unit='colord.service' requested by ':1.45' (uid=1000 pid=1065 comm="/nix/store/symdfd6vaa2dp2qj3j3x6xgvg0v360al-elemen")
Jul 12 05:50:29 pixie systemd[1]: Starting Manage, Install and Generate Color Profiles...
Jul 12 05:50:29 pixie dbus-daemon[738]: [system] Successfully activated service 'org.freedesktop.ColorManager'
Jul 12 05:50:29 pixie systemd[1]: Started Manage, Install and Generate Color Profiles.
Jul 12 05:50:29 pixie io.elementary.dpms-helper.desktop[1067]: org.gnome.settings-daemon.plugins.power manage-dpms-defaults is false.
Jul 12 05:50:29 pixie io.elementary.dpms-helper.desktop[1067]: Using settings found in io.elementary.dpms (0 seconds = Never).
Jul 12 05:50:29 pixie io.elementary.dpms-helper.desktop[1067]:     Standby: 900 seconds
Jul 12 05:50:29 pixie io.elementary.dpms-helper.desktop[1067]:     Suspend: 0 seconds
Jul 12 05:50:29 pixie io.elementary.dpms-helper.desktop[1067]:     Off: 0 seconds
Jul 12 05:50:29 pixie dbus-daemon[738]: [system] Successfully activated service 'org.freedesktop.UPower'
Jul 12 05:50:29 pixie systemd[1]: Started Power Management Daemon.
Jul 12 05:50:29 pixie dbus-daemon[738]: [system] Successfully activated service 'org.freedesktop.locale1'
Jul 12 05:50:29 pixie systemd[1]: Started Locale Service.
Jul 12 05:50:29 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='ca.desrt.dconf' requested by ':1.24' (uid=1000 pid=1092 comm="/nix/store/symdfd6vaa2dp2qj3j3x6xgvg0v360al-elemen")
Jul 12 05:50:29 pixie dbus-daemon[944]: [session uid=1000 pid=942] Successfully activated service 'ca.desrt.dconf'
Jul 12 05:50:29 pixie kernel: traps: .gala-wrapped[1181] trap int3 ip:7f259a713423 sp:7ffc84050ba0 error:0 in libglib-2.0.so.0.5800.2[7f259a6cb000+9d000]
Jul 12 05:50:29 pixie .gala-wrapped[1181]: Settings schema 'org.gnome.desktop.peripherals.touchscreen' does not contain a key named 'output'
Jul 12 05:50:29 pixie gnome-session-binary[930]: WARNING: Application 'gala.desktop' killed by signal 5
Jul 12 05:50:29 pixie gnome-session[930]: gnome-session-binary[930]: WARNING: Application 'gala.desktop' killed by signal 5
Jul 12 05:50:29 pixie cupsd[809]: Expiring subscriptions...
Jul 12 05:50:30 pixie colord[1166]: Created directory: /var/lib/net-snmp
Jul 12 05:50:30 pixie colord[1166]: Created directory: /var/lib/net-snmp/mib_indexes
Jul 12 05:50:30 pixie .gala-wrapped[1207]: Settings schema 'org.gnome.desktop.peripherals.touchscreen' does not contain a key named 'output'
Jul 12 05:50:30 pixie kernel: traps: .gala-wrapped[1207] trap int3 ip:7fe738532423 sp:7ffc7002c430 error:0 in libglib-2.0.so.0.5800.2[7fe7384ea000+9d000]
Jul 12 05:50:30 pixie gnome-session-binary[930]: WARNING: Application 'gala.desktop' killed by signal 5
Jul 12 05:50:30 pixie gnome-session[930]: gnome-session-binary[930]: WARNING: Application 'gala.desktop' killed by signal 5
Jul 12 05:50:30 pixie gnome-session[930]: gnome-session-binary[930]: WARNING: App 'gala.desktop' respawning too quickly
Jul 12 05:50:30 pixie gnome-session-binary[930]: Unrecoverable failure in required component gala.desktop
Jul 12 05:50:30 pixie gnome-session-binary[930]: WARNING: App 'gala.desktop' respawning too quickly
Jul 12 05:50:30 pixie gnome-session-f[1214]: Cannot open display: 
Jul 12 05:50:30 pixie gnome-session-binary[930]: Entering running state
Jul 12 05:50:30 pixie systemd[1]: Stopped Session c1 of user lightdm.
Jul 12 05:50:30 pixie systemd-logind[775]: Removed session c1.
Jul 12 05:50:30 pixie systemd[1]: user-runtime-dir@78.service: Unit not needed anymore. Stopping.
Jul 12 05:50:30 pixie systemd[1]: Stopping User Manager for UID 78...
Jul 12 05:50:30 pixie systemd[889]: Stopped target Default.
Jul 12 05:50:30 pixie systemd[889]: Stopped target Basic System.
Jul 12 05:50:30 pixie systemd[889]: Stopped target Sockets.
Jul 12 05:50:30 pixie systemd[889]: Stopped target Timers.
Jul 12 05:50:30 pixie systemd[889]: Closed Sound System.
Jul 12 05:50:30 pixie systemd[889]: Stopped target Paths.
Jul 12 05:50:30 pixie systemd[889]: Reached target Shutdown.
Jul 12 05:50:30 pixie systemd[889]: Starting Exit the Session...
Jul 12 05:50:30 pixie systemd[890]: pam_unix(systemd-user:session): session closed for user lightdm
Jul 12 05:50:30 pixie systemd[1]: user-runtime-dir@78.service: Unit not needed anymore. Stopping.
Jul 12 05:50:30 pixie systemd[1]: Stopped User Manager for UID 78.
Jul 12 05:50:30 pixie systemd[1]: user-runtime-dir@78.service: Unit not needed anymore. Stopping.
Jul 12 05:50:30 pixie systemd[1]: Removed slice user-78.slice.
Jul 12 05:50:30 pixie systemd[1]: Stopping /run/user/78 mount wrapper...
Jul 12 05:50:30 pixie systemd[1]: Stopped /run/user/78 mount wrapper.
Jul 12 05:50:30 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.gnome.zeitgeist.Engine' requested by ':1.40' (uid=1000 pid=1235 comm="zeitgeist-datahub ")
Jul 12 05:50:30 pixie polkitd[785]: Registered Authentication Agent for unix-session:2 (system bus name :1.54 [/nix/store/qyirla0lwcc9k78bjszpwykcbbh61z3g-pantheon-agent-polkit-0.1.6/libexec/policykit-1-pantheon/io.elementary.pantheon-agent-polkit], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
Jul 12 05:50:30 pixie dbus-daemon[738]: [system] Activating via systemd: service name='org.freedesktop.GeoClue2' unit='geoclue.service' requested by ':1.53' (uid=1000 pid=1232 comm="/nix/store/8kh3cz3z6ix0myrj4130qmqpldwgpb99-panthe")
Jul 12 05:50:30 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.ayatana.bamf' requested by ':1.37' (uid=1000 pid=1221 comm="/run/current-system/sw/bin/plank ")
Jul 12 05:50:30 pixie systemd[1]: Starting Location Lookup Service...
Jul 12 05:50:30 pixie dbus-daemon[738]: [system] Successfully activated service 'org.freedesktop.GeoClue2'
Jul 12 05:50:30 pixie systemd[1]: Started Location Lookup Service.
Jul 12 05:50:30 pixie dbus-daemon[944]: [session uid=1000 pid=942] Successfully activated service 'org.gnome.zeitgeist.Engine'
Jul 12 05:50:30 pixie zeitgeist-datah[1272]: zeitgeist-datahub.vala:224: Unable to get name "org.gnome.zeitgeist.datahub" on the bus!
Jul 12 05:50:30 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.gnome.evolution.dataserver.Sources5' requested by ':1.47' (uid=1000 pid=1234 comm="/nix/store/9shjhpa0vsgm9bkhg8y7469rm9ca20w5-elemen")
Jul 12 05:50:30 pixie dbus-daemon[944]: [session uid=1000 pid=942] Successfully activated service 'org.ayatana.bamf'
Jul 12 05:50:31 pixie dbus-daemon[944]: [session uid=1000 pid=942] Successfully activated service 'org.gnome.evolution.dataserver.Sources5'
Jul 12 05:50:31 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.gnome.evolution.dataserver.Calendar7' requested by ':1.47' (uid=1000 pid=1234 comm="/nix/store/9shjhpa0vsgm9bkhg8y7469rm9ca20w5-elemen")
Jul 12 05:50:31 pixie dbus-daemon[944]: [session uid=1000 pid=942] Successfully activated service 'org.gnome.evolution.dataserver.Calendar7'
Jul 12 05:50:31 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.gnome.evolution.dataserver.AddressBook9' requested by ':1.49' (uid=1000 pid=1318 comm="/nix/store/bn1id6sm7v7xqjnhymb0x3q3j00jnbqc-evolut")
Jul 12 05:50:31 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.gtk.vfs.Metadata' requested by ':1.49' (uid=1000 pid=1318 comm="/nix/store/bn1id6sm7v7xqjnhymb0x3q3j00jnbqc-evolut")
Jul 12 05:50:31 pixie dbus-daemon[944]: [session uid=1000 pid=942] Successfully activated service 'org.gtk.vfs.Metadata'
Jul 12 05:50:31 pixie dbus-daemon[944]: [session uid=1000 pid=942] Successfully activated service 'org.gnome.evolution.dataserver.AddressBook9'
Jul 12 05:50:33 pixie kernel: nau8825 i2c-10508825:00: Disable clock for power saving when no headset connected
Jul 12 05:50:35 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.gtk.vfs.UDisks2VolumeMonitor' requested by ':1.36' (uid=1000 pid=1220 comm="/nix/store/224jbmzg4409sznv1cwclw8g7as980g0-wingpa")
Jul 12 05:50:35 pixie dbus-daemon[738]: [system] Activating via systemd: service name='org.freedesktop.UDisks2' unit='udisks2.service' requested by ':1.66' (uid=1000 pid=1359 comm="/nix/store/5hand4ksm2zqnpgf73599j07p44a3lv0-gvfs-1")
Jul 12 05:50:35 pixie systemd[1]: Starting Disk Manager...
Jul 12 05:50:35 pixie udisksd[1362]: udisks daemon version 2.8.1 starting
Jul 12 05:50:35 pixie udisksd[1362]: Failed to load config files: Failed to get contents of the config dir (/etc/libblockdev/conf.d/)Error opening directory “/etc/libblockdev/conf.d/”: No such file or directory. Using the built-in config
Jul 12 05:50:35 pixie dbus-daemon[738]: [system] Successfully activated service 'org.freedesktop.UDisks2'
Jul 12 05:50:35 pixie systemd[1]: Started Disk Manager.
Jul 12 05:50:35 pixie udisksd[1362]: Acquired the name org.freedesktop.UDisks2 on the system message bus
Jul 12 05:50:35 pixie dbus-daemon[944]: [session uid=1000 pid=942] Successfully activated service 'org.gtk.vfs.UDisks2VolumeMonitor'
Jul 12 05:50:35 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.gtk.vfs.GPhoto2VolumeMonitor' requested by ':1.36' (uid=1000 pid=1220 comm="/nix/store/224jbmzg4409sznv1cwclw8g7as980g0-wingpa")
Jul 12 05:50:35 pixie dbus-daemon[944]: [session uid=1000 pid=942] Successfully activated service 'org.gtk.vfs.GPhoto2VolumeMonitor'
Jul 12 05:50:35 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.gtk.vfs.MTPVolumeMonitor' requested by ':1.36' (uid=1000 pid=1220 comm="/nix/store/224jbmzg4409sznv1cwclw8g7as980g0-wingpa")
Jul 12 05:50:35 pixie dbus-daemon[944]: [session uid=1000 pid=942] Successfully activated service 'org.gtk.vfs.MTPVolumeMonitor'
Jul 12 05:50:35 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.gtk.vfs.AfcVolumeMonitor' requested by ':1.36' (uid=1000 pid=1220 comm="/nix/store/224jbmzg4409sznv1cwclw8g7as980g0-wingpa")
Jul 12 05:50:35 pixie org.gtk.vfs.AfcVolumeMonitor[944]: Volume monitor alive
Jul 12 05:50:36 pixie dbus-daemon[944]: [session uid=1000 pid=942] Successfully activated service 'org.gtk.vfs.AfcVolumeMonitor'
Jul 12 05:50:36 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.gtk.vfs.GoaVolumeMonitor' requested by ':1.36' (uid=1000 pid=1220 comm="/nix/store/224jbmzg4409sznv1cwclw8g7as980g0-wingpa")
Jul 12 05:50:36 pixie dbus-daemon[944]: [session uid=1000 pid=942] Successfully activated service 'org.gtk.vfs.GoaVolumeMonitor'
Jul 12 05:50:36 pixie .wingpanel-wrap[1220]: DBusService.vala:64: Service registration suceeded
Jul 12 05:50:36 pixie .wingpanel-wrap[1220]: desktop-file-service.vala:117: Dawati is not understood
Jul 12 05:50:38 pixie .io.elementary.[1421]: gtk_box_gadget_distribute: assertion 'size >= 0' failed in GtkNotebook
Jul 12 05:50:38 pixie nscd[739]: 739 checking for monitored file `/etc/netgroup': No such file or directory
Jul 12 05:50:51 pixie cupsd[809]: Saving subscriptions.conf...
Jul 12 05:50:51 pixie cupsd[809]: Expiring subscriptions...
Jul 12 05:51:05 pixie kernel: rfkill: input handler enabled
Jul 12 05:51:06 pixie acpid[740]: client 847[0:0] has disconnected
Jul 12 05:51:11 pixie login[796]: pam_unix(login:session): session opened for user jlong by LOGIN(uid=0)
Jul 12 05:51:11 pixie systemd-logind[775]: New session 4 of user jlong.
Jul 12 05:51:11 pixie systemd[1]: Started Session 4 of user jlong.
Jul 12 05:51:30 pixie .geoclue-wrappe[1260]: Service not used for 60 seconds. Shutting down..
Jul 12 05:51:56 pixie systemd[1]: Started Nix Daemon.
Jul 12 05:51:56 pixie nix-daemon[1480]: accepted connection from pid 1475, user jlong
Jul 12 05:51:59 pixie nix-daemon[1480]: unexpected Nix daemon error: interrupted by the user
Jul 12 05:52:03 pixie kernel: IPv6: ADDRCONF(NETDEV_UP): wlp1s0: link is not ready
Jul 12 05:52:03 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:52:03 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:52:03 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:52:03 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:52:03 pixie kernel: IPv6: ADDRCONF(NETDEV_UP): wlp1s0: link is not ready
Jul 12 05:52:03 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:52:03 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:52:03 pixie kernel: IPv6: ADDRCONF(NETDEV_UP): wlp1s0: link is not ready
Jul 12 05:52:03 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:52:03 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:52:03 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:52:03 pixie kernel: IPv6: ADDRCONF(NETDEV_UP): wlp1s0: link is not ready
Jul 12 05:52:03 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:52:03 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:52:03 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:52:03 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:52:03 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:52:03 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:52:03 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:52:03 pixie dbus-daemon[738]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service' requested by ':1.7' (uid=0 pid=753 comm="/nix/store/gaslixpxqqsmdj4lalhklkxa6l26xki7-networ")
Jul 12 05:52:03 pixie systemd[1]: Starting Network Manager Script Dispatcher Service...
Jul 12 05:52:03 pixie dbus-daemon[738]: [system] Successfully activated service 'org.freedesktop.nm_dispatcher'
Jul 12 05:52:03 pixie systemd[1]: Started Network Manager Script Dispatcher Service.
Jul 12 05:52:03 pixie nm-dispatcher[1495]: req:1 'down' [wlp1s0]: new request (1 scripts)
Jul 12 05:52:03 pixie nm-dispatcher[1495]: req:1 'down' [wlp1s0]: start running ordered scripts...
Jul 12 05:52:07 pixie wpa_supplicant[869]: wlp1s0: SME: Trying to authenticate with e2:b4:f7:04:1d:4a (SSID='StreamlineModerne' freq=5220 MHz)
Jul 12 05:52:07 pixie kernel: wlp1s0: authenticate with e2:b4:f7:04:1d:4a
Jul 12 05:52:07 pixie kernel: wlp1s0: send auth to e2:b4:f7:04:1d:4a (try 1/3)
Jul 12 05:52:07 pixie kernel: wlp1s0: authenticated
Jul 12 05:52:07 pixie wpa_supplicant[869]: wlp1s0: Trying to associate with e2:b4:f7:04:1d:4a (SSID='StreamlineModerne' freq=5220 MHz)
Jul 12 05:52:07 pixie kernel: wlp1s0: associate with e2:b4:f7:04:1d:4a (try 1/3)
Jul 12 05:52:07 pixie kernel: wlp1s0: RX AssocResp from e2:b4:f7:04:1d:4a (capab=0x1511 status=0 aid=3)
Jul 12 05:52:07 pixie kernel: wlp1s0: associated
Jul 12 05:52:07 pixie wpa_supplicant[869]: wlp1s0: Associated with e2:b4:f7:04:1d:4a
Jul 12 05:52:07 pixie wpa_supplicant[869]: wlp1s0: CTRL-EVENT-SUBNET-STATUS-UPDATE status=0
Jul 12 05:52:07 pixie wpa_supplicant[869]: wlp1s0: WPA: Key negotiation completed with e2:b4:f7:04:1d:4a [PTK=CCMP GTK=CCMP]
Jul 12 05:52:07 pixie wpa_supplicant[869]: wlp1s0: CTRL-EVENT-CONNECTED - Connection to e2:b4:f7:04:1d:4a completed [id=0 id_str=]
Jul 12 05:52:07 pixie kernel: IPv6: ADDRCONF(NETDEV_CHANGE): wlp1s0: link becomes ready
Jul 12 05:52:07 pixie wpa_supplicant[869]: wlp1s0: CTRL-EVENT-SIGNAL-CHANGE above=0 signal=-57 noise=9999 txrate=6000
Jul 12 05:52:07 pixie dhclient[1523]: DHCPREQUEST for 192.168.0.108 on wlp1s0 to 255.255.255.255 port 67
Jul 12 05:52:07 pixie dhclient[1523]: DHCPACK of 192.168.0.108 from 192.168.0.1
Jul 12 05:52:07 pixie dhclient[1523]: bound to 192.168.0.108 -- renewal in 20314 seconds.
Jul 12 05:52:07 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activating service name='org.freedesktop.systemd1' requested by ':1.14' (uid=1000 pid=1058 comm="/nix/store/symdfd6vaa2dp2qj3j3x6xgvg0v360al-elemen")
Jul 12 05:52:07 pixie dbus-daemon[944]: [session uid=1000 pid=942] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
Jul 12 05:52:07 pixie .gsd-sharing-wr[1058]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jul 12 05:52:07 pixie .gsd-sharing-wr[1058]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jul 12 05:52:07 pixie .gsd-sharing-wr[1058]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jul 12 05:52:07 pixie .gsd-sharing-wr[1058]: Failed to StopUnit service: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
Jul 12 05:52:07 pixie nscd[739]: 739 monitored file `/etc/resolv.conf` was written to
Jul 12 05:52:07 pixie systemd[1]: Stopping Name Service Cache Daemon...
Jul 12 05:52:07 pixie wpa_supplicant[869]: wlp1s0: CTRL-EVENT-SIGNAL-CHANGE above=1 signal=-63 noise=9999 txrate=866700
Jul 12 05:52:07 pixie systemd[1]: Stopped Name Service Cache Daemon.
Jul 12 05:52:07 pixie systemd[1]: Starting Name Service Cache Daemon...
Jul 12 05:52:07 pixie nm-dispatcher[1495]: req:2 'up' [wlp1s0]: new request (1 scripts)
Jul 12 05:52:07 pixie nm-dispatcher[1495]: req:2 'up' [wlp1s0]: start running ordered scripts...
Jul 12 05:52:07 pixie nm-dispatcher[1495]: req:3 'connectivity-change': new request (1 scripts)
Jul 12 05:52:07 pixie nscd[1581]: 1581 monitoring file `/etc/passwd` (1)
Jul 12 05:52:07 pixie nscd[1581]: 1581 monitoring directory `/etc` (2)
Jul 12 05:52:07 pixie nscd[1581]: 1581 monitoring file `/etc/group` (3)
Jul 12 05:52:07 pixie nscd[1581]: 1581 monitoring directory `/etc` (2)
Jul 12 05:52:07 pixie nscd[1581]: 1581 monitoring file `/etc/hosts` (4)
Jul 12 05:52:07 pixie nscd[1581]: 1581 monitoring directory `/etc` (2)
Jul 12 05:52:07 pixie nscd[1581]: 1581 monitoring file `/etc/resolv.conf` (5)
Jul 12 05:52:07 pixie nscd[1581]: 1581 monitoring directory `/etc` (2)
Jul 12 05:52:07 pixie nscd[1581]: 1581 monitoring file `/etc/services` (6)
Jul 12 05:52:07 pixie nscd[1581]: 1581 monitoring directory `/etc` (2)
Jul 12 05:52:07 pixie nscd[1581]: 1581 disabled inotify-based monitoring for file `/etc/netgroup': No such file or directory
Jul 12 05:52:07 pixie nscd[1581]: 1581 stat failed for file `/etc/netgroup'; will try again later: No such file or directory
Jul 12 05:52:07 pixie nm-dispatcher[1495]: req:3 'connectivity-change': start running ordered scripts...
Jul 12 05:52:07 pixie systemd[1]: Started Name Service Cache Daemon.
Jul 12 05:52:09 pixie nscd[1581]: 1581 monitored file `/etc/resolv.conf` was written to
Jul 12 05:52:09 pixie systemd[1]: Stopping Name Service Cache Daemon...
Jul 12 05:52:09 pixie systemd[1]: Stopped Name Service Cache Daemon.
Jul 12 05:52:09 pixie systemd[1]: Starting Name Service Cache Daemon...
Jul 12 05:52:09 pixie nscd[1666]: 1666 monitoring file `/etc/passwd` (1)
Jul 12 05:52:09 pixie nscd[1666]: 1666 monitoring directory `/etc` (2)
Jul 12 05:52:09 pixie nscd[1666]: 1666 monitoring file `/etc/group` (3)
Jul 12 05:52:09 pixie nscd[1666]: 1666 monitoring directory `/etc` (2)
Jul 12 05:52:09 pixie nscd[1666]: 1666 monitoring file `/etc/hosts` (4)
Jul 12 05:52:09 pixie nscd[1666]: 1666 monitoring directory `/etc` (2)
Jul 12 05:52:09 pixie nscd[1666]: 1666 monitoring file `/etc/resolv.conf` (5)
Jul 12 05:52:09 pixie nscd[1666]: 1666 monitoring directory `/etc` (2)
Jul 12 05:52:09 pixie nscd[1666]: 1666 monitoring file `/etc/services` (6)
Jul 12 05:52:09 pixie nscd[1666]: 1666 monitoring directory `/etc` (2)
Jul 12 05:52:09 pixie nscd[1666]: 1666 disabled inotify-based monitoring for file `/etc/netgroup': No such file or directory
Jul 12 05:52:09 pixie nscd[1666]: 1666 stat failed for file `/etc/netgroup'; will try again later: No such file or directory
Jul 12 05:52:09 pixie systemd[1]: Started Name Service Cache Daemon.
Jul 12 05:52:10 pixie dhclient[1615]: XMT: Confirm on wlp1s0, interval 1080ms.
Jul 12 05:52:10 pixie dhclient[1615]: RCV: Reply message on wlp1s0 from fe80::c24a:ff:fefc:1172.
Jul 12 05:52:10 pixie dhclient[1615]: message status code NotOnLink.
Jul 12 05:52:10 pixie dhclient[1615]: XMT: Solicit on wlp1s0, interval 1040ms.
Jul 12 05:52:10 pixie dhclient[1615]: RCV: Advertise message on wlp1s0 from fe80::c24a:ff:fefc:1172.
Jul 12 05:52:10 pixie nix-daemon[1480]: accepted connection from pid 1683, user jlong
Jul 12 05:52:11 pixie dhclient[1615]: XMT: Request on wlp1s0, interval 1030ms.
Jul 12 05:52:11 pixie dhclient[1615]: RCV: Reply message on wlp1s0 from fe80::c24a:ff:fefc:1172.
Jul 12 05:52:11 pixie nm-dispatcher[1495]: req:4 'dhcp6-change' [wlp1s0]: new request (1 scripts)
Jul 12 05:52:11 pixie nm-dispatcher[1495]: req:4 'dhcp6-change' [wlp1s0]: start running ordered scripts...
Jul 12 05:52:11 pixie nm-dispatcher[1495]: req:5 'dhcp6-change' [wlp1s0]: new request (1 scripts)
Jul 12 05:52:11 pixie nm-dispatcher[1495]: req:5 'dhcp6-change' [wlp1s0]: start running ordered scripts...
Jul 12 05:52:11 pixie io.elementary.cerbere.desktop[1215]: Failed to register: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
Jul 12 05:52:12 pixie nm-dispatcher[1495]: req:6 'dhcp6-change' [wlp1s0]: new request (1 scripts)
Jul 12 05:52:12 pixie nm-dispatcher[1495]: req:6 'dhcp6-change' [wlp1s0]: start running ordered scripts...
Jul 12 05:52:19 pixie wpa_supplicant[869]: wlp1s0: CTRL-EVENT-SIGNAL-CHANGE above=1 signal=-46 noise=9999 txrate=866700
Jul 12 05:52:20 pixie systemd-timesyncd[628]: Synchronized to time server 4.53.160.75:123 (0.nixos.pool.ntp.org).
Jul 12 05:52:26 pixie wpa_supplicant[869]: wlp1s0: CTRL-EVENT-SIGNAL-CHANGE above=1 signal=-46 noise=9999 txrate=866700
Jul 12 05:52:29 pixie nscd[1666]: 1666 checking for monitored file `/etc/netgroup': No such file or directory
Jul 12 05:55:30 pixie cupsd[809]: Expiring subscriptions...
Jul 12 05:56:21 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:56:21 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:56:21 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:56:21 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:56:21 pixie .wingpanel-wrap[1220]: g_bytes_compare: assertion 'bytes1 != NULL' failed
Jul 12 05:59:40 pixie nix-daemon[1480]: accepted connection from pid 4912, user jlong
```
