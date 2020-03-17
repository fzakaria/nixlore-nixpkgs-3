From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Tue, 17 Mar 2020 04:22:02 +0000
Message-ID: <81626.c599870322@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-599870322
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just played with it in VM for a while. Some stuff from logs:

On startup

- [ ] ...
    ```
    Mar 17 03:39:20 nixos tracker-store.desktop[1347]: Error: GDBus.Error:org.freedesktop.DBus.Error.InvalidArgs: Call to StartServiceByName has wrong args (si, expected su)
    ```
- [x] likely fixed in https://gitlab.gnome.org/GNOME/tracker-miners/-/merge_requests/148
    ```
    Mar 17 03:39:44 nixos dbus-daemon[1068]: [session uid=1000 pid=1068] Activating via systemd: service name='org.freedesktop.Tracker1' unit='tracker-store.service' requested by ':1.66' (uid=1000 pid=1346 comm="/nix/store/z2zn6i0gqpg0gh1rw0pn7n35ml2zmq06-tracke" label="kernel")
    Mar 17 03:39:44 nixos .tracker-miner-[1346]: Failed to set scheduler settings: Operation not permitted
    Mar 17 03:39:44 nixos systemd[1062]: Starting Tracker metadata database store and lookup manager...
    -- Subject: A start job for unit UNIT has begun execution
    -- Defined-By: systemd
    -- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
    -- 
    -- A start job for unit UNIT has begun execution.
    -- 
    -- The job identifier is 200.
    ```
- [ ] ...
    ```
    Mar 17 03:39:46 nixos .gnome-software[1348]: GError set over the top of a previous GError or uninitialized memory.
                                                 This indicates a bug in someone's code. You must ensure an error is NULL before it's set.
                                                 The overwriting error message was: Error opening directory “/usr/share/metainfo”: No such file or directory
    Mar 17 03:39:46 nixos .gnome-software[1348]: GError set over the top of a previous GError or uninitialized memory.
                                                 This indicates a bug in someone's code. You must ensure an error is NULL before it's set.
                                                 The overwriting error message was: Error opening directory “/usr/share/applications”: No such file or directory
    Mar 17 03:39:46 nixos .gnome-software[1348]: xb_builder_ensure: assertion 'error == NULL || *error == NULL' failed
    Mar 17 03:39:46 nixos .gnome-software[1348]: enabled plugins: desktop-categories, fwupd, os-release, packagekit, packagekit-local, packagekit-offline, packagekit-proxy, packagekit-refine-repos, packagekit-refresh, packagekit-upgrade, packagekit-url-to-app, desktop-menu-path, flatpak, hardcoded-blacklist, hardcoded-popular, packagekit-refine, rewrite-resource, odrs, packagekit-history, provenance, systemd-updates, generic-updates, provenance-license, icons, key-colors, key-colors-metadata
    Mar 17 03:39:46 nixos .gnome-software[1348]: disabled plugins: dpkg, dummy, fedora-langpacks, fedora-pkgdb-collections, repos, appstream
    ```
When screen is blanked:

- [x] https://gitlab.gnome.org/GNOME/gnome-shell/issues/2371
    ```
    Mär 12 06:58:40 xps-9370 gnome-shell[2576]: JS ERROR: TypeError: this._authPrompt is undefined
                                             _escape@resource:///org/gnome/shell/ui/unlockDialog.js:764:13
    ```
When enabling rygel  (Media sharing) in g-c-c

- [x] https://gitlab.gnome.org/GNOME/rygel/issues/153
    ```
    Mar 17 04:03:10 nixos systemd[1062]: Starting Rygel DLNA/UPnP server...
    -- Subject: A start job for unit UNIT has begun execution
    -- Defined-By: systemd
    -- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
    -- 
    -- A start job for unit UNIT has begun execution.
    -- 
    -- The job identifier is 248.
    Mar 17 04:03:10 nixos .rygel-wrapped[2320]: Failed to load user configuration: No such file or directory
    Mar 17 04:03:10 nixos .rygel-wrapped[2320]: Failed to get log level from configuration: No value available
    Mar 17 04:03:10 nixos .rygel-wrapped[2320]: rygel-acl.vala:143: No ACL fallback policy found. Using “allow”
    Mar 17 04:03:10 nixos .rygel-wrapped[2320]: Rygel v0.38.3 starting…
    Mar 17 04:03:11 nixos systemd[1062]: Started Rygel DLNA/UPnP server.
    -- Subject: A start job for unit UNIT has finished successfully
    -- Defined-By: systemd
    -- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
    -- 
    -- A start job for unit UNIT has finished successfully.
    -- 
    -- The job identifier is 248.
    Mar 17 04:03:12 nixos kernel: show_signal: 11 callbacks suppressed
    Mar 17 04:03:12 nixos kernel: traps: .rygel-wrapped[2320] trap int3 ip:7f2db53643f5 sp:7ffda1ec4990 error:0 in libglib-2.0.so.0.6400.1[7f2db532a000+81000]
    Mar 17 04:03:12 nixos systemd[1]: Created slice system-systemd\x2dcoredump.slice.
    -- Subject: A start job for unit system-systemd\x2dcoredump.slice has finished successfully
    -- Defined-By: systemd
    -- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
    -- 
    -- A start job for unit system-systemd\x2dcoredump.slice has finished successfully.
    -- 
    -- The job identifier is 1862.
    Mar 17 04:03:12 nixos systemd[1]: Started Process Core Dump (PID 2325/UID 0).
    -- Subject: A start job for unit systemd-coredump@0-2325-0.service has finished successfully
    -- Defined-By: systemd
    -- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
    -- 
    -- A start job for unit systemd-coredump@0-2325-0.service has finished successfully.
    -- 
    -- The job identifier is 1861.
    Mar 17 04:03:13 nixos systemd[1062]: rygel.service: Main process exited, code=dumped, status=5/TRAP
    -- Subject: Unit process exited
    -- Defined-By: systemd
    -- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
    -- 
    -- An ExecStart= process belonging to unit UNIT has exited.
    -- 
    -- The process' exit code is 'dumped' and its exit status is 5.
    Mar 17 04:03:13 nixos systemd[1062]: rygel.service: Failed with result 'core-dump'.
    -- Subject: Unit failed
    -- Defined-By: systemd
    -- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
    -- 
    -- The unit UNIT has entered the 'failed' state with result 'core-dump'.
    Mar 17 04:03:13 nixos systemd-coredump[2326]: Process 2320 (.rygel-wrapped) of user 1000 dumped core.
    -- Subject: Process 2320 (.rygel-wrapped) dumped core
    -- Defined-By: systemd
    -- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
    -- Documentation: man:core(5)
    -- 
    -- Process 2320 (.rygel-wrapped) crashed and dumped core.
    -- 
    -- This usually indicates a programming error in the crashing program and
    -- should be reported to its vendor as a bug.
    Mar 17 04:03:13 nixos systemd[1]: systemd-coredump@0-2325-0.service: Succeeded.
    -- Subject: Unit succeeded
    -- Defined-By: systemd
    -- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
    -- 
    -- The unit systemd-coredump@0-2325-0.service has successfully entered the 'dead' state.
    Mar 17 04:03:13 nixos systemd[1062]: rygel.service: Scheduled restart job, restart counter is at 1.
    -- Subject: Automatic restarting of a unit has been scheduled
    -- Defined-By: systemd
    -- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
    -- 
    -- Automatic restarting of the unit UNIT has been scheduled, as the result for
    -- the configured Restart= setting for the unit.
    Mar 17 04:03:13 nixos systemd[1062]: Stopped Rygel DLNA/UPnP server.
    -- Subject: A stop job for unit UNIT has finished
    -- Defined-By: systemd
    -- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
    -- 
    -- A stop job for unit UNIT has finished.
    -- 
    -- The job identifier is 257 and the job result is done.
    ```
Running epiphany

- [ ] ...
    ```
    Mar 17 04:38:25 nixos dbus-daemon[1068]: [session uid=1000 pid=1068] Successfully activated service 'org.freedesktop.impl.portal.desktop.gtk'
    Mar 17 04:38:25 nixos systemd[1062]: Started Portal service (GTK+/GNOME implementation).
    -- Subject: A start job for unit UNIT has finished successfully
    -- Defined-By: systemd
    -- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
    -- 
    -- A start job for unit UNIT has finished successfully.
    -- 
    -- The job identifier is 323.
    Mar 17 04:38:25 nixos .xdg-desktop-po[2730]: org.gnome.Mutter.ScreenCast API version not compatible
    Mar 17 04:38:25 nixos .xdg-desktop-po[2730]: org.gnome.Mutter.ScreenCast API version not compatible
    Mar 17 04:38:27 nixos .xdg-desktop-po[2715]: Failed connect to PipeWire: Couldn't connect PipeWire remote
    Mar 17 04:38:28 nixos dbus-daemon[1068]: [session uid=1000 pid=1068] Successfully activated service 'org.freedesktop.portal.Desktop'
    Mar 17 04:38:28 nixos systemd[1062]: Started Portal service.
    -- Subject: A start job for unit UNIT has finished successfully
    -- Defined-By: systemd
    -- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
    -- 
    -- A start job for unit UNIT has finished successfully.
    -- 
    -- The job identifier is 305.

    ```
Starting geary

- [ ] ...
    ```
    Mar 17 04:40:37 nixos dbus-daemon[1068]: [session uid=1000 pid=1068] Successfully activated service 'org.gnome.Geary'
    Mar 17 04:40:39 nixos org.gnome.Geary[1068]: WaylandCompositor requires eglBindWaylandDisplayWL, eglUnbindWaylandDisplayWL and eglQueryWaylandBuffer.
    Mar 17 04:40:39 nixos org.gnome.Geary[1068]: Nested Wayland compositor could not initialize EGL
    Mar 17 04:40:40 nixos org.gnome.Geary[1068]: *[wrn] 04:40:40.0579 geary:application-client.vala:855: Error creating controller: No such secret collection at path: /org/freedesktop/secrets/collection/login
    Mar 17 04:40:41 nixos org.gnome.Geary[1068]: *[wrn] 04:40:41.0994 geary:application-client.vala:312: Failed to exec lsb_release: Failed to execute child process “lsb_release” (No such file or directory)

    Mar 17 04:42:21 nixos org.gnome.Geary[1068]: ![crt] 04:42:21.0629 GLib-GIO:g_bus_unwatch_name: assertion 'watcher_id > 0' failed
    Mar 17 04:42:21 nixos org.gnome.Geary[1068]: *[wrn] 04:42:21.0638 geary:notification-badge.vala:48: Failed to register Unity Launcher Entry: An object is already exported for the interface com.canonical.Unity.LauncherEntry at /org/gnome/Geary/plugin/notificationbadge
    Mar 17 04:42:21 nixos org.gnome.Geary[1068]: ![crt] 04:42:21.0643 GLib-GIO:g_bus_unwatch_name: assertion 'watcher_id > 0' failed
    Mar 17 04:42:21 nixos org.gnome.Geary[1068]: *[wrn] 04:42:21.0648 geary:notification-badge.vala:48: Failed to register Unity Launcher Entry: An object is already exported for the interface com.canonical.Unity.LauncherEntry at /org/gnome/Geary/plugin/notificationbadge
    Mar 17 04:42:24 nixos org.gnome.Geary[1068]: *[wrn] 04:42:24.0569 geary:application-client.vala:855: Error creating controller: No such secret collection at path: /org/freedesktop/secrets/collection/login
    Mar 17 04:42:25 nixos org.gnome.Geary[1068]: *[wrn] 04:42:25.0067 geary:application-client.vala:312: Failed to exec lsb_release: Failed to execute child process “lsb_release” (No such file or directory)

    Mar 17 04:42:27 nixos org.gnome.Geary[1068]: *[wrn] 04:42:27.0801 GLib-GObject:invalid (NULL) pointer instance
    Mar 17 04:42:27 nixos org.gnome.Geary[1068]: ![crt] 04:42:27.0806 GLib-GObject:g_signal_connect_object: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
    Mar 17 04:42:27 nixos org.gnome.Geary[1068]: *[wrn] 04:42:27.0809 GLib-GObject:invalid (NULL) pointer instance
    Mar 17 04:42:27 nixos org.gnome.Geary[1068]: ![crt] 04:42:27.0813 GLib-GObject:g_signal_connect_object: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
    Mar 17 04:42:27 nixos org.gnome.Geary[1068]: ![crt] 04:42:27.0817 geary:application_controller_get_account_contexts: assertion 'APPLICATION_IS_CONTROLLER (self)' failed
    Mar 17 04:42:27 nixos org.gnome.Geary[1068]: ![crt] 04:42:27.0820 [no domain]:gee_iterable_iterator: assertion 'self != NULL' failed
    Mar 17 04:42:27 nixos org.gnome.Geary[1068]: ![crt] 04:42:27.0824 [no domain]:gee_iterator_next: assertion 'self != NULL' failed
    Mar 17 04:42:27 nixos org.gnome.Geary[1068]: ![crt] 04:42:27.0827 geary:application_controller_register_window: assertion 'APPLICATION_IS_CONTROLLER (self)' failed
    Mar 17 04:42:27 nixos org.gnome.Geary[1068]: ![crt] 04:42:27.0950 geary:application_controller_clear_new_messages: assertion 'APPLICATION_IS_CONTROLLER (self)' failed
    ```
starting cheese

- [ ] ...
    ```
    Mar 17 04:56:00 nixos .cheese-wrapped[3872]: cheese-application.vala:214: Error during camera setup: No device found
    Mar 17 04:56:00 nixos .cheese-wrapped[3872]: cheese_camera_device_get_name: assertion 'CHEESE_IS_CAMERA_DEVICE (device)' failed
    Mar 17 04:56:00 nixos .cheese-wrapped[3872]: g_variant_new_string: assertion 'string != NULL' failed
    Mar 17 04:56:00 nixos .cheese-wrapped[3872]: g_variant_ref_sink: assertion 'value != NULL' failed
    Mar 17 04:56:00 nixos .cheese-wrapped[3872]: g_settings_schema_key_type_check: assertion 'value != NULL' failed
    Mar 17 04:56:00 nixos .cheese-wrapped[3872]: g_variant_get_type_string: assertion 'value != NULL' failed
    Mar 17 04:56:00 nixos .cheese-wrapped[3872]: g_settings_set_value: key 'camera' in 'org.gnome.Cheese' expects type 's', but a GVariant of type '(null)' was given
    Mar 17 04:56:00 nixos .cheese-wrapped[3872]: g_variant_unref: assertion 'value != NULL' failed
    Mar 17 04:56:00 nixos .cheese-wrapped[3872]: cheese_preferences_dialog_setup_resolutions_for_device: assertion 'device != NULL' failed

    ```
opening contacts for the first time and choosing local address book

- [ ] ...
    ```
    Mar 17 04:57:47 nixos .gnome-contacts[3934]: __lambda74_: assertion 'selected_store != NULL' failed
    ```
starting clocks

- [x] https://gitlab.gnome.org/GNOME/gnome-clocks/issues/89
    ```
    Mar 17 05:00:42 nixos .gnome-clocks-w[4008]: Theme parsing error: <broken file>:1:0: Failed to import: The resource at “/org/gnome/clocks/css/gnome-clocks.adwaita.css” does not exist
    ```
when closing maps

- [ ] ...
    ```
    Mar 17 05:07:33 nixos .gnome-maps-wra[4035]: JS ERROR: Gio.IOErrorEnum: An object is already exported for the interface org.gnome.Sysprof3.Profiler at /org/gtk/Profiler
                                                 vfunc_dbus_unregister@resource:///org/gnome/Maps/js/application.js:280:15
                                                 main@resource:///org/gnome/Maps/js/main.js:57:24
                                                 run@resource:///org/gnome/gjs/modules/script/package.js:222:19
                                                 start@resource:///org/gnome/gjs/modules/script/package.js:206:5
                                                 @/nix/store/br3kyzmbbmvh8hk1ig7jrywpphi3yn1p-gnome-maps-3.36.0/bin/.gnome-maps-wrapped:2:17
    ```
starting eog (only with fullscreen plug-in enabled?)

- [x] https://github.com/NixOS/nixpkgs/issues/82525
    ```
    Mar 17 05:10:21 nixos .eog-wrapped[4341]: Failed to load shared library '/nix/store/99dyvzldywzy0jvq834xz6djxc38vy8l-eog-3.36.0/lib/libeog.so' referenced by the typelib: /nix/store/99dyvzldywzy0jvq834xz6djxc38vy8l-eog-3.36.0/lib/libeog.so: cannot open shared object file: No such file or directory
    Mar 17 05:10:21 nixos .eog-wrapped[4341]: Error while calling 'EogWindowActivatable.activate': Could not locate eog_window_activatable_activate: /nix/store/99dyvzldywzy0jvq834xz6djxc38vy8l-eog-3.36.0/lib/libeog.so: cannot open shared object file: No such file or directory
    ```
starting seahorse

- [ ] ...
    ```
    Mar 17 05:12:14 nixos dbus-daemon[1068]: [session uid=1000 pid=1068] Successfully activated service 'org.gnome.seahorse.Application'
    Mar 17 05:12:22 nixos .seahorse-wrapp[4410]: gkr-backend.vala:89: couldn't load all secret collections: No such secret collection at path: /org/freedesktop/secrets/collection/login
    Mar 17 05:12:22 nixos .seahorse-wrapp[4410]: g_task_return_boolean: assertion '!task->ever_returned' failed
    ```
