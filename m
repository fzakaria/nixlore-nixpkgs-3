From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.03] gnome3.tracker: 2.1.6 -> 2.1.8
Date: Thu, 18 Apr 2019 08:57:28 +0000
Message-ID: <59788.c484415388@nixpkgs.nixlore.dev>
In-Reply-To: <59788@nixpkgs.nixlore.dev>
References: <59788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59788#issuecomment-484415388
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I built and tested it and the problem has indeed vanished. Tracker is happily indexing my files at the moment.  However, there are definitely still a lot of things broken.  But  **LGTM** this particular PR.

There do still seem to be some issues with some certain services in Gnome.  But lets open new issues for those.  Especially the `Characters` Service still crashes though I'm not sure what its purpose is

```
Apr 18 10:51:53 t430s dbus-daemon[2030]: [session uid=1000 pid=2030] Successfully activated service 'org.gnome.Calculator.SearchProvider'
Apr 18 10:51:53 t430s dbus-daemon[2030]: [session uid=1000 pid=2030] Successfully activated service 'org.gnome.clocks'
Apr 18 10:51:53 t430s org.gnome.Chara[3564]: JS ERROR: Error: Requiring GjsPrivate, version none: Typelib file for namespace 'Gtk', version '3.0' not found
                                             @resource:///org/gnome/gjs/modules/overrides/Gio.js:22:5
                                             @resource:///org/gnome/gjs/modules/package.js:32:7
                                             @/nix/store/3ng1zq5766agr78gnjd9fmfigrcaa23l-gnome-characters-3.30.0/share/org.gnome.Characters/org.gnome.Characters.BackgroundService:2:1
Apr 18 10:51:53 t430s org.gnome.Characters.BackgroundService[2030]: Script /nix/store/3ng1zq5766agr78gnjd9fmfigrcaa23l-gnome-characters-3.30.0/share/org.gnome.Characters/org.gnome.Characters.BackgroundService threw an exception
Apr 18 10:51:53 t430s dbus-daemon[2030]: [session uid=1000 pid=2030] Activated service 'org.gnome.Characters.BackgroundService' failed: Process org.gnome.Characters.BackgroundService exited with status 1
Apr 18 10:51:53 t430s dbus-daemon[2030]: [session uid=1000 pid=2030] Activating service name='org.gnome.Characters.BackgroundService' requested by ':1.7' (uid=1000 pid=2100 comm="/nix/store/a1qmiazqw8a7qpsggn6i73pqh7hc83bd-gnome-")
Apr 18 10:51:53 t430s dbus-daemon[2030]: [session uid=1000 pid=2030] Successfully activated service 'org.gnome.Photos'
Apr 18 10:51:53 t430s org.gnome.Chara[3601]: JS ERROR: Error: Requiring GjsPrivate, version none: Typelib file for namespace 'Gtk', version '3.0' not found
                                             @resource:///org/gnome/gjs/modules/overrides/Gio.js:22:5
                                             @resource:///org/gnome/gjs/modules/package.js:32:7
                                             @/nix/store/3ng1zq5766agr78gnjd9fmfigrcaa23l-gnome-characters-3.30.0/share/org.gnome.Characters/org.gnome.Characters.BackgroundService:2:1
Apr 18 10:51:53 t430s org.gnome.Characters.BackgroundService[2030]: Script /nix/store/3ng1zq5766agr78gnjd9fmfigrcaa23l-gnome-characters-3.30.0/share/org.gnome.Characters/org.gnome.Characters.BackgroundService threw an exception
Apr 18 10:51:54 t430s dbus-daemon[2030]: [session uid=1000 pid=2030] Activated service 'org.gnome.Characters.BackgroundService' failed: Process org.gnome.Characters.BackgroundService exited with status 1
Apr 18 10:51:54 t430s dbus-daemon[2030]: [session uid=1000 pid=2030] Successfully activated service 'org.gnome.Contacts.SearchProvider'
Apr 18 10:51:54 t430s gnome-terminal-server[3565]: Display does not support owner-change; copy/paste will be broken!
Apr 18 10:51:54 t430s dbus-daemon[2030]: [session uid=1000 pid=2030] Successfully activated service 'org.gnome.Terminal'
```

Also, Gnome Music Instantly crashes when you try to play any song after a second of audio
```
Apr 18 10:55:44 t430s dbus-daemon[2030]: [session uid=1000 pid=2030] Activating service name='com.intel.dleyna-server' requested by ':1.171' (uid=1000 pid=4338 comm="/nix/store/0n8slcq8p5x31kc9hncabsqq9y3fpkzp-python")
Apr 18 10:55:44 t430s dleyna-server-service[4359]: dLeyna core version 0.6.0
Apr 18 10:55:44 t430s dleyna-server-service[4359]: dleyna-server-service version 0.6.0
Apr 18 10:55:44 t430s dleyna-server-service[4359]: Load file [(null)]
Apr 18 10:55:44 t430s dleyna-server-service[4359]: [General settings]
Apr 18 10:55:44 t430s dleyna-server-service[4359]: Never Quit: F
Apr 18 10:55:44 t430s dleyna-server-service[4359]: Connector Name: dbus
Apr 18 10:55:44 t430s dleyna-server-service[4359]: Port: 0
Apr 18 10:55:44 t430s dleyna-server-service[4359]: Push host port: 0
Apr 18 10:55:44 t430s dleyna-server-service[4359]: [Logging settings]
Apr 18 10:55:44 t430s dleyna-server-service[4359]: Log Type : 0
Apr 18 10:55:44 t430s dleyna-server-service[4359]: Log Level: 0x13
Apr 18 10:55:44 t430s dleyna-server-service[4359]: [Network filtering settings]
Apr 18 10:55:44 t430s dleyna-server-service[4359]: Enabled : F
Apr 18 10:55:44 t430s dleyna-server-service[4359]: Entries: (null)
Apr 18 10:55:44 t430s dbus-daemon[2030]: [session uid=1000 pid=2030] Successfully activated service 'com.intel.dleyna-server'
Apr 18 10:55:44 t430s dleyna-renderer-service[4337]: dLeyna: Exit
Apr 18 10:55:47 t430s org.gnome.Music.desktop[2100]: Traceback (most recent call last):
Apr 18 10:55:47 t430s org.gnome.Music.desktop[2100]:   File "/nix/store/dy2v5r08x2cwz4ai69sv6n8dyp33921b-gnome-music-3.30.2/lib/python3.7/site-packages/gnomemusic/widgets/smoothscale.py", line 110, in _on_state_change
Apr 18 10:55:47 t430s org.gnome.Music.desktop[2100]:     self._update_timeout()
Apr 18 10:55:47 t430s org.gnome.Music.desktop[2100]:   File "/nix/store/dy2v5r08x2cwz4ai69sv6n8dyp33921b-gnome-music-3.30.2/lib/python3.7/site-packages/gnomemusic/widgets/smoothscale.py", line 199, in _update_timeout
Apr 18 10:55:47 t430s org.gnome.Music.desktop[2100]:     timeout_period, self._update_position_callback)
Apr 18 10:55:47 t430s org.gnome.Music.desktop[2100]:   File "/nix/store/9jyqlkf8q1disirs79pqh5pwcdxhmd9f-python3.7-pygobject-3.30.4/lib/python3.7/site-packages/gi/overrides/GLib.py", line 610, in timeout_add
Apr 18 10:55:47 t430s org.gnome.Music.desktop[2100]:     return GLib.timeout_add(priority, interval, function, *user_data)
Apr 18 10:55:47 t430s org.gnome.Music.desktop[2100]: OverflowError: -15734 not in range 0 to 4294967295
Apr 18 10:55:49 t430s dleyna-server-service[4359]: dLeyna: Exit


```
