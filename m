From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Thu, 24 Aug 2017 00:35:17 +0000
Message-ID: <28053.c324499615@nixpkgs.nixlore.dev>
In-Reply-To: <28053@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#issuecomment-324499615
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the applications and found the following problems:

1. ~~GPaste does not start~~ See #28893
    ```
    $ gpaste-client

    ** (gpaste-client:30400): CRITICAL **: Error calling StartServiceByName for org.gnome.GPaste: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit org.gnome.GPaste.service not found.
    ```
2. ~~GNOME Weather does not start when launched through DBus (e.g. through GNOME Shell Applications menu)~~
    ```
    $ gapplication launch org.gnome.Weather.Application
    error sending Activate message to application: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.gnome.Weather.Application exited with status 1
    $ journalctl -b | tail
    Aug 24 00:54:14 kaiser dbus-daemon[15694]: Activating service name='org.gnome.Weather.Application'
    Aug 24 00:54:14 kaiser org.gnome.Weather.Application[15694]: Unsatisfied dependency: Requiring GWeather, version 3.0: Typelib file for namespace 'GWeather', version '3.0' not found
    Aug 24 00:54:14 kaiser dbus-daemon[15694]: Activated service 'org.gnome.Weather.Application' failed: Process org.gnome.Weather.Application exited with status 1
    ```
3. ~~GNOME Maps does not start when launched through DBus~~
    ```
    $ gapplication launch org.gnome.Maps
    error sending Activate message to application: GDBus.Error:org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.gnome.Maps exited with status 1
    $ journalctl -b | tail
    Aug 24 01:08:54 kaiser dbus-daemon[15694]: Activating service name='org.gnome.Maps'
    Aug 24 01:08:54 kaiser org.gnome.Maps[15694]: Unsatisfied dependency: Requiring Champlain, version 0.12: Typelib file for namespace 'Champlain', version '0.12' not found
    Aug 24 01:08:54 kaiser dbus-daemon[15694]: Activated service 'org.gnome.Maps' failed: Process org.gnome.Maps exited with status 1
    ```
4. ~~Characters does not start~~
    ```
    $ gnome-characters

    ** (org.gnome.Characters:17931): WARNING **: Error retrieving accessibility bus address: org.freedesktop.systemd1.NoSuchUnit: Unit at-spi-dbus-bus.service not found.
    Gjs-Message: JS LOG: Characters Application started
    Gjs-Message: JS LOG: Missing GSettings schema org.gnome.desktop.input-sources
    ```
5. ~~Logs does not start~~
    ```
    $ gnome-logs

    (gnome-logs:18185): GLib-GIO-ERROR **: Settings schema 'org.gnome.desktop.interface' is not installed
    ```
6. ~~GNOME Shell Extension Preferences do not start~~
    ```
    $ gnome-shell-extension-prefs

    ** (gnome-shell-extension-prefs:27396): WARNING **: Error retrieving accessibility bus address: org.freedesktop.systemd1.NoSuchUnit: Unit at-spi-dbus-bus.service not found.

    (gnome-shell-extension-prefs:27396): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
    fish: “gnome-shell-extension-prefs” terminated by signal SIGTRAP (Trace or breakpoint trap)
    ```
7. ~~IBus Setup does not start~~
    ```
    $ ibus-setup
    Traceback (most recent call last):
      File "/nix/store/vnh7m05l0ns4lq4x32hz2lc7v7lls1wn-ibus-1.5.16/share/ibus/setup/main.py", line 34, in <module>
        from gi import require_version as gi_require_version
    ModuleNotFoundError: No module named 'gi'
    ```
8. ~~Geoclue misses `glib-networking` dependency~~
    ```
    Aug 24 02:26:00 kaiser geoclue[3823]: Failed to query location: TLS/SSL support not available; install glib-networking
    ```
9. ~~Whenever I search something in the dash, an “Authentication Required” dialogue from GNOME Calendar will pop up~~ See #28955
    ```
    $ journalctl -b | tail
    Aug 24 02:02:21 kaiser .gnome-contacts[28500]: e_module_load_all_in_directory: Error opening directory “/nix/store/f0v39ny7zzri8y1vqbvkiqnl2caqlp3h-evolution-data-server-3.24.3/lib/evolution-data-server/credential-modules”: No such file or directory
    Aug 24 02:02:21 kaiser dbus-daemon[15694]: Successfully activated service 'org.gnome.Contacts.SearchProvider'
    Aug 24 02:02:23 kaiser .gnome-contacts[28500]: edsf-persona-store.vala:2588: Error in address book view query: Authentication required
    Aug 24 02:02:23 kaiser .gnome-contacts[28500]: gtk_list_store_insert_before: assertion 'iter_is_valid (sibling, list_store)' failed
    Aug 24 02:02:23 kaiser .gnome-contacts[28500]: gtk_list_store_set_valist: assertion 'iter_is_valid (iter, list_store)' failed
    Aug 24 02:02:23 kaiser .gnome-contacts[28500]: gtk_list_store_insert_before: assertion 'iter_is_valid (sibling, list_store)' failed
    Aug 24 02:02:23 kaiser .gnome-contacts[28500]: gtk_list_store_set_valist: assertion 'iter_is_valid (iter, list_store)' failed
    Aug 24 02:02:23 kaiser .gnome-contacts[28500]: gtk_list_store_insert_before: assertion 'iter_is_valid (sibling, list_store)' failed
    Aug 24 02:02:23 kaiser .gnome-contacts[28500]: gtk_list_store_set_valist: assertion 'iter_is_valid (iter, list_store)' failed
    ```
10. ~~There are some messages about missing TrackerTokenizer in the journal after searching.~~
    ```
    Aug 24 02:16:33 kaiser .tracker-store-[30087]: Could not create FTS insert statement: no such tokenizer: TrackerTokenizer
    Aug 24 02:16:34 kaiser .gnome-document[30679]: JS ERROR: Unable to run FetchIdsJob: Tracker.Error: no such tokenizer: TrackerTokenizer
                                                   FetchIdsJob<.run/<@resource:///org/gnome/Documents/js/shellSearchProvider.js:320:30
                                                   TrackerConnectionQueue<._queueCollector@resource:///org/gnome/Documents/js/trackerController.js:100:9
                                                   wrapper@resource:///org/gnome/gjs/modules/lang.js:178:22
                                                   bind/<@resource:///org/gnome/gjs/modules/lang.js:95:16
                                                   main@resource:///org/gnome/Documents/js/main.js:47:12
                                                   run@resource:///org/gnome/gjs/modules/package.js:192:12
                                                   @/nix/store/mvcdk4w40xvwzmwfxd7zpdgcg3jxn12b-gnome-documents-3.24.2/bin/.gnome-documents-wrapped:6:1
    ```
11. Every time I use `nixos-rebuid switch` the gdm is restarted, even when adding a trivial package.
    ```
    created 31534 symlinks in user environment
    gtk-update-icon-cache: Cache file created successfully.
    Warning in file "/nix/store/72sn3x8bx7p2d79d4qycrm3kkc61cb89-system-path/share/applications/org.gnome.Epiphany.desktop": usage of MIME type "multipart/related" is discouraged ("multipart" is a media type that probably does not make sense in this context)
    install-info: warning: no info dir entry in `/nix/store/72sn3x8bx7p2d79d4qycrm3kkc61cb89-system-path/share/info/time.info'
    building path(s) ‘/nix/store/j7q3dxq5mv8z0p41hghnja1jav8vkhhd-dbus-1’
    building path(s) ‘/nix/store/p8bl59nan3pd8nni70k1nvzh7pv2jfy8-unit-polkit.service’
    building path(s) ‘/nix/store/sxaipxl92xah9cj2cacm1159pj8l5z4c-unit-systemd-fsck-.service’
    building path(s) ‘/nix/store/9w2m88ip3a8bii29wbm9xp6i5wid093v-xsession’
    building path(s) ‘/nix/store/zxjf9nqlhxamp01ij0z5yc1w2z6xyg0s-unit-dbus.service’
    building path(s) ‘/nix/store/y7mcp76zccjhsr5mzh7zsrczj08kgw10-desktops’
    building path(s) ‘/nix/store/mg1ym0a5lscz0g2hzfmhc7l2n8r8k6w3-user-units’
    building path(s) ‘/nix/store/54x1zfymfhjcldrx88s9vz0hw6dmqijb-unit-display-manager.service’
    building path(s) ‘/nix/store/947w44x7dqvz84kf75lws9ibxkwznwby-system-units’
    building path(s) ‘/nix/store/sigjqv7l93mgv66wv95dy78nmdlpilkq-etc’
    building path(s) ‘/nix/store/i3hhn0y9kprzsmlb3j33mixsp9jiw1bg-nixos-system-kaiser-17.09.git.c4e4afb’
    stopping the following units: systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service
    NOT restarting the following changed units: display-manager.service
    activating the configuration...
    setting up /etc...
    setting up tmpfiles
    reloading the following units: dbus.service
    restarting the following units: polkit.service
    starting the following units: systemd-udevd-control.socket, systemd-udevd-kernel.socket
    ```
