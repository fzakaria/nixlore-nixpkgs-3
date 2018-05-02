From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GDM wayland improvements
Date: Wed, 02 May 2018 16:31:04 +0000
Message-ID: <39615.c386039312@nixpkgs.nixlore.dev>
In-Reply-To: <39615@nixpkgs.nixlore.dev>
References: <39615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39615#issuecomment-386039312
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: This only happens when using `boot.plymouth.enable = true`

Tried it again, turns out that I just had to wait a bit and GDM would launch. Looking at the journal it seems the first attempt to launch fails:
```
mai 02 17:47:57 x1 gsettings[1303]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
...
mai 02 17:47:57 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: Could not parse desktop file orca-autostart.desktop or it references a not found TryExec binary
mai 02 17:47:57 x1 gnome-session-binary[1302]: WARNING: Could not parse desktop file orca-autostart.desktop or it references a not found TryExec binary
...
mai 02 17:47:58 x1 .gnome-shell-wr[1341]: Failed to find schema: org.gnome.settings-daemon.plugins.xsettings
mai 02 17:47:58 x1 .gnome-shell-wr[1341]: Failed to apply DRM plane transform 0: Permission denied
mai 02 17:47:58 x1 .gnome-shell-wr[1341]: clutter_actor_get_width: assertion 'CLUTTER_IS_ACTOR (self)' failed
mai 02 17:47:58 x1 .gnome-shell-wr[1341]: clutter_actor_get_height: assertion 'CLUTTER_IS_ACTOR (self)' failed
mai 02 17:47:58 x1 .gnome-shell-wr[1341]: clutter_actor_get_width: assertion 'CLUTTER_IS_ACTOR (self)' failed
mai 02 17:47:58 x1 .gnome-shell-wr[1341]: clutter_actor_get_height: assertion 'CLUTTER_IS_ACTOR (self)' failed
mai 02 17:47:58 x1 org.gnome.Shell.desktop[1341]: wayland-egl: could not open /dev/dri/card0 (Permission denied)

... a bit later ...

mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: Application 'org.gnome.Shell.desktop' failed to register before timeout
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: Application 'org.gnome.Shell.desktop' failed to register before timeout
mai 02 17:49:28 x1 gnome-session-binary[1302]: Unrecoverable failure in required component org.gnome.Shell.desktop
mai 02 17:49:28 x1 gnome-session-f[2090]: Cannot open display: 
mai 02 17:49:28 x1 org.gnome.SettingsDaemon.Clipboard.desktop[2096]: Cannot open display:
mai 02 17:49:28 x1 org.gnome.SettingsDaemon.XSettings.desktop[2091]: Cannot open display:
mai 02 17:49:28 x1 org.gnome.SettingsDaemon.Color.desktop[2098]: Cannot open display:
mai 02 17:49:28 x1 org.gnome.SettingsDaemon.Keyboard.desktop[2103]: Cannot open display:
mai 02 17:49:28 x1 org.gnome.SettingsDaemon.MediaKeys.desktop[2104]: Cannot open display:
mai 02 17:49:28 x1 org.gnome.SettingsDaemon.Power.desktop[2109]: Cannot open display:
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.XSettings.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.XSettings.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Clipboard.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Clipboard.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Color.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Color.desktop' exited with code 1
mai 02 17:49:28 x1 org.gnome.SettingsDaemon.Wacom.desktop[2127]: Cannot open display:
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Keyboard.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Keyboard.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.MediaKeys.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.MediaKeys.desktop' exited with code 1
mai 02 17:49:28 x1 org.gnome.SettingsDaemon.Clipboard.desktop[2133]: Cannot open display:
mai 02 17:49:28 x1 org.gnome.SettingsDaemon.XSettings.desktop[2131]: Cannot open display:
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Power.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Power.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Wacom.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Wacom.desktop' exited with code 1
mai 02 17:49:28 x1 org.gnome.SettingsDaemon.Keyboard.desktop[2138]: Cannot open display:
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.XSettings.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.XSettings.desktop' respawning too quickly
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.XSettings.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session-binary[1302]: Unrecoverable failure in required component org.gnome.SettingsDaemon.XSettings.desktop
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.XSettings.desktop' respawning too quickly
mai 02 17:49:28 x1 org.gnome.SettingsDaemon.Color.desktop[2136]: Cannot open display:
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Clipboard.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Clipboard.desktop' respawning too quickly
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Clipboard.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session-binary[1302]: Unrecoverable failure in required component org.gnome.SettingsDaemon.Clipboard.desktop
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Clipboard.desktop' respawning too quickly
mai 02 17:49:28 x1 org.gnome.SettingsDaemon.MediaKeys.desktop[2139]: Cannot open display:
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Color.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Color.desktop' respawning too quickly
mai 02 17:49:28 x1 gnome-session-binary[1302]: Unrecoverable failure in required component org.gnome.SettingsDaemon.Color.desktop
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Color.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Color.desktop' respawning too quickly
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Keyboard.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Keyboard.desktop' respawning too quickly
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Keyboard.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session-binary[1302]: Unrecoverable failure in required component org.gnome.SettingsDaemon.Keyboard.desktop
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Keyboard.desktop' respawning too quickly
mai 02 17:49:28 x1 org.gnome.SettingsDaemon.Power.desktop[2141]: Cannot open display:
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.MediaKeys.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.MediaKeys.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.MediaKeys.desktop' respawning too quickly
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.MediaKeys.desktop' respawning too quickly
mai 02 17:49:28 x1 gnome-session-binary[1302]: Unrecoverable failure in required component org.gnome.SettingsDaemon.MediaKeys.desktop
mai 02 17:49:28 x1 gnome-session-f[2144]: Cannot open display: 
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Power.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session[1302]: gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Power.desktop' respawning too quickly
mai 02 17:49:28 x1 gnome-session-binary[1302]: Unrecoverable failure in required component org.gnome.SettingsDaemon.Power.desktop
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Power.desktop' exited with code 1
mai 02 17:49:28 x1 gnome-session-binary[1302]: WARNING: App 'org.gnome.SettingsDaemon.Power.desktop' respawning too quickly
mai 02 17:49:28 x1 gnome-session-f[2143]: Cannot open display: 
mai 02 17:49:28 x1 org.gnome.SettingsDaemon.Wacom.desktop[2142]: Cannot open display:
mai 02 17:49:28 x1 gnome-session-f[2149]: Cannot open display: 
mai 02 17:49:28 x1 gnome-session-f[2145]: Cannot open display: 
mai 02 17:49:28 x1 .gsd-smartcard-[2122]: Unable to register client: GDBus.Error:org.freedesktop.DBus.Error.NoReply: Message recipient disconnected from message bus without replying
mai 02 17:49:28 x1 org.gnome.Shell.desktop[1341]: (EE)
mai 02 17:49:28 x1 org.gnome.Shell.desktop[1341]: Fatal server error:
mai 02 17:49:28 x1 org.gnome.Shell.desktop[1341]: (EE) Error sending request: Broken pipe
mai 02 17:49:28 x1 org.gnome.Shell.desktop[1341]: (EE)
mai 02 17:49:28 x1 gdm[1117]: GLib: g_variant_new_string: assertion 'string != NULL' failed
mai 02 17:49:28 x1 systemd-logind[1084]: Removed session c1.
mai 02 17:49:28 x1 systemd[1]: Stopping User Manager for UID 132...
```

Afterwards systemd tries again and things seems to work.

```
mai 02 17:49:28 x1 systemd-logind[1084]: New session c2 of user gdm.
mai 02 17:49:28 x1 systemd[2165]: pam_unix(systemd-user:session): session opened for user gdm by (uid=0)
...
...
...
mai 02 17:49:28 x1 gsettings[2204]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
mai 02 17:49:28 x1 gnome-session[2201]: gnome-session-binary[2201]: WARNING: Could not parse desktop file orca-autostart.desktop or it references a not found TryExec binary
mai 02 17:49:28 x1 gnome-session-binary[2201]: WARNING: Could not parse desktop file orca-autostart.desktop or it references a not found TryExec binary
mai 02 17:49:28 x1 .gnome-shell-wr[2208]: Failed to find schema: org.gnome.settings-daemon.plugins.xsettings
mai 02 17:49:28 x1 org.gnome.Shell.desktop[2208]: glamor: EGL version 1.4 (DRI2):
```

I'm guessing `org.gnome.Shell.desktop[1341]: wayland-egl: could not open /dev/dri/card0 (Permission denied)` might be the main culprit, and that the gdm service needs another target to avoid launching too early?

(I use `boot.plymouth.enable = true;` in my config, which probably isn't relevant, but might be).
