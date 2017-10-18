From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch/test issue with GNOME
Date: Wed, 18 Oct 2017 22:05:17 +0000
Message-ID: <21439.c337741787@nixpkgs.nixlore.dev>
In-Reply-To: <21439@nixpkgs.nixlore.dev>
References: <21439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21439#issuecomment-337741787
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh there's a bunch of stuff in the logs that looks suspicious:

```
eqyiel@ayanami ~ % journalctl -b -2 | grep -C 10 "Stopped target Current graphical user session."
Oct 16 12:39:32 ayanami.maher.fyi rtkit-daemon[1204]: Successfully made thread 24068 of process 24068 (/nix/store/62yaisnk2a7di012sv01gvgbvrcy4m28-pulseaudio-11.0/bin/pulseaudio) owned by '1000' high priority at nice level -11.
Oct 16 12:39:32 ayanami.maher.fyi rtkit-daemon[1204]: Supervising 4 threads of 2 processes of 1 users.
Oct 16 12:39:32 ayanami.maher.fyi pulseaudio[24068]: Daemon already running.
Oct 16 12:39:32 ayanami.maher.fyi xsession[24054]: 31
Oct 16 12:39:32 ayanami.maher.fyi xsession[24054]: Warning: graphical-session.target changed on disk. Run 'systemctl --user daemon-reload' to reload units.
Oct 16 12:39:32 ayanami.maher.fyi xsession[24054]: /nix/store/6nc3q6ghipnc8w9irn7zkcw5f84zc8wx-xsession: Window manager 'gnome3' not found.
Oct 16 12:39:33 ayanami.maher.fyi gnome-session[24078]: gnome-session-binary[24078]: WARNING: Could not parse desktop file devilspie.desktop or it references a not found TryExec binary
Oct 16 12:39:33 ayanami.maher.fyi gnome-session[24078]: gnome-session-binary[24078]: WARNING: Could not parse desktop file slack.desktop or it references a not found TryExec binary
Oct 16 12:39:33 ayanami.maher.fyi gnome-session[24078]: gnome-session-binary[24078]: CRITICAL: gsm_manager_set_phase: assertion 'GSM_IS_MANAGER (manager)' failed
Oct 16 12:39:33 ayanami.maher.fyi gnome-session-binary[24078]: CRITICAL: gsm_manager_set_phase: assertion 'GSM_IS_MANAGER (manager)' failed
Oct 16 12:39:33 ayanami.maher.fyi systemd[1141]: Stopped target Current graphical user session.
Oct 16 12:39:33 ayanami.maher.fyi pulseaudio[1211]: XIO:  fatal IO error 11 (Resource temporarily unavailable) on X server ":1"
Oct 16 12:39:33 ayanami.maher.fyi pulseaudio[1211]:       after 12 requests (6 known processed) with 0 events remaining.
Oct 16 12:39:33 ayanami.maher.fyi systemd[1141]: pulseaudio.service: Main process exited, code=exited, status=1/FAILURE
Oct 16 12:39:33 ayanami.maher.fyi systemd[1141]: pulseaudio.service: Unit entered failed state.
Oct 16 12:39:33 ayanami.maher.fyi bluetoothd[820]: Endpoint unregistered: sender=:1.29 path=/MediaEndpoint/A2DPSource
Oct 16 12:39:33 ayanami.maher.fyi bluetoothd[820]: Endpoint unregistered: sender=:1.29 path=/MediaEndpoint/A2DPSink
Oct 16 12:39:33 ayanami.maher.fyi gdm-autologin][24041]: pam_unix(gdm-autologin:session): session closed for user eqyiel
Oct 16 12:39:33 ayanami.maher.fyi gdm[24009]: GdmDisplay: display lasted 1.339851 seconds
Oct 16 12:39:33 ayanami.maher.fyi systemd-logind[958]: Removed session 5.
Oct 16 12:39:33 ayanami.maher.fyi systemd[1]: Created slice User Slice of gdm.
--
Oct 16 12:58:09 ayanami.maher.fyi rtkit-daemon[1204]: Successfully made thread 24656 of process 24656 (/nix/store/62yaisnk2a7di012sv01gvgbvrcy4m28-pulseaudio-11.0/bin/pulseaudio) owned by '1000' high priority at nice level -11.
Oct 16 12:58:09 ayanami.maher.fyi rtkit-daemon[1204]: Supervising 4 threads of 2 processes of 1 users.
Oct 16 12:58:09 ayanami.maher.fyi pulseaudio[24656]: Daemon already running.
Oct 16 12:58:09 ayanami.maher.fyi xsession[24642]: 27
Oct 16 12:58:09 ayanami.maher.fyi systemd[1141]: Reached target Current graphical user session.
Oct 16 12:58:09 ayanami.maher.fyi xsession[24642]: /nix/store/6nc3q6ghipnc8w9irn7zkcw5f84zc8wx-xsession: Window manager 'gnome3' not found.
Oct 16 12:58:10 ayanami.maher.fyi gnome-session[24666]: gnome-session-binary[24666]: WARNING: Could not parse desktop file devilspie.desktop or it references a not found TryExec binary
Oct 16 12:58:10 ayanami.maher.fyi gnome-session[24666]: gnome-session-binary[24666]: WARNING: Could not parse desktop file slack.desktop or it references a not found TryExec binary
Oct 16 12:58:10 ayanami.maher.fyi gnome-session[24666]: gnome-session-binary[24666]: CRITICAL: gsm_manager_set_phase: assertion 'GSM_IS_MANAGER (manager)' failed
Oct 16 12:58:10 ayanami.maher.fyi gnome-session-binary[24666]: CRITICAL: gsm_manager_set_phase: assertion 'GSM_IS_MANAGER (manager)' failed
Oct 16 12:58:10 ayanami.maher.fyi systemd[1141]: Stopped target Current graphical user session.
Oct 16 12:58:10 ayanami.maher.fyi pulseaudio[24104]: XIO:  fatal IO error 11 (Resource temporarily unavailable) on X server ":2"
Oct 16 12:58:10 ayanami.maher.fyi pulseaudio[24104]:       after 14 requests (6 known processed) with 0 events remaining.
Oct 16 12:58:10 ayanami.maher.fyi systemd[1141]: pulseaudio.service: Main process exited, code=exited, status=1/FAILURE
Oct 16 12:58:10 ayanami.maher.fyi bluetoothd[820]: Endpoint unregistered: sender=:1.129 path=/MediaEndpoint/A2DPSource
Oct 16 12:58:10 ayanami.maher.fyi bluetoothd[820]: Endpoint unregistered: sender=:1.129 path=/MediaEndpoint/A2DPSink
Oct 16 12:58:10 ayanami.maher.fyi systemd[1141]: pulseaudio.service: Unit entered failed state.
Oct 16 12:58:10 ayanami.maher.fyi gdm-password][24621]: pam_unix(gdm-password:session): session closed for user eqyiel
Oct 16 12:58:10 ayanami.maher.fyi gdm[24009]: GdmDisplay: display lasted 1.411901 seconds
Oct 16 12:58:10 ayanami.maher.fyi /nix/store/3aaalwlzws7nsikvx0vgzdm7zvrsayr1-gdm-3.24.2/libexec/gdm-x-session[24101]: (II) systemd-logind: got resume for 13:67
Oct 16 12:58:10 ayanami.maher.fyi /nix/store/3aaalwlzws7nsikvx0vgzdm7zvrsayr1-gdm-3.24.2/libexec/gdm-x-session[24101]: (II) systemd-logind: got resume for 13:64
--
Oct 16 12:58:19 ayanami.maher.fyi pulseaudio[24727]: Daemon already running.
Oct 16 12:58:19 ayanami.maher.fyi xsession[24713]: 27
Oct 16 12:58:19 ayanami.maher.fyi systemd[1141]: Reached target Current graphical user session.
Oct 16 12:58:19 ayanami.maher.fyi xsession[24713]: /nix/store/6nc3q6ghipnc8w9irn7zkcw5f84zc8wx-xsession: Window manager 'gnome3' not found.
Oct 16 12:58:19 ayanami.maher.fyi gnome-session[24737]: gnome-session-binary[24737]: WARNING: Could not parse desktop file devilspie.desktop or it references a not found TryExec binary
Oct 16 12:58:19 ayanami.maher.fyi gnome-session-binary[24737]: WARNING: Could not parse desktop file devilspie.desktop or it references a not found TryExec binary
Oct 16 12:58:19 ayanami.maher.fyi gnome-session[24737]: gnome-session-binary[24737]: WARNING: Could not parse desktop file slack.desktop or it references a not found TryExec binary
Oct 16 12:58:19 ayanami.maher.fyi gnome-session-binary[24737]: WARNING: Could not parse desktop file slack.desktop or it references a not found TryExec binary
Oct 16 12:58:19 ayanami.maher.fyi gnome-session[24737]: gnome-session-binary[24737]: CRITICAL: gsm_manager_set_phase: assertion 'GSM_IS_MANAGER (manager)' failed
Oct 16 12:58:19 ayanami.maher.fyi gnome-session-binary[24737]: CRITICAL: gsm_manager_set_phase: assertion 'GSM_IS_MANAGER (manager)' failed
Oct 16 12:58:19 ayanami.maher.fyi systemd[1141]: Stopped target Current graphical user session.
Oct 16 12:58:19 ayanami.maher.fyi pulseaudio[24686]: XIO:  fatal IO error 11 (Resource temporarily unavailable) on X server ":2"
Oct 16 12:58:19 ayanami.maher.fyi pulseaudio[24686]:       after 14 requests (6 known processed) with 0 events remaining.
Oct 16 12:58:19 ayanami.maher.fyi /nix/store/3aaalwlzws7nsikvx0vgzdm7zvrsayr1-gdm-3.24.2/libexec/gdm-x-session[24704]: (**) Option "fd" "28"
Oct 16 12:58:19 ayanami.maher.fyi /nix/store/3aaalwlzws7nsikvx0vgzdm7zvrsayr1-gdm-3.24.2/libexec/gdm-x-session[24704]: (II) event15 - (II) SynPS/2 Synaptics TouchPad: (II) device removed
Oct 16 12:58:19 ayanami.maher.fyi systemd[1141]: pulseaudio.service: Main process exited, code=exited, status=1/FAILURE
Oct 16 12:58:19 ayanami.maher.fyi systemd[1141]: pulseaudio.service: Unit entered failed state.
Oct 16 12:58:19 ayanami.maher.fyi bluetoothd[820]: Endpoint unregistered: sender=:1.175 path=/MediaEndpoint/A2DPSource
Oct 16 12:58:19 ayanami.maher.fyi systemd[1141]: pulseaudio.service: Failed with result 'exit-code'.
Oct 16 12:58:19 ayanami.maher.fyi bluetoothd[820]: Endpoint unregistered: sender=:1.175 path=/MediaEndpoint/A2DPSink
Oct 16 12:58:19 ayanami.maher.fyi /nix/store/3aaalwlzws7nsikvx0vgzdm7zvrsayr1-gdm-3.24.2/libexec/gdm-x-session[24704]: (II) evdev: ThinkPad Extra Buttons: Close
--
Oct 16 12:59:49 ayanami.maher.fyi rtkit-daemon[1204]: Successfully made thread 24859 of process 24859 (/nix/store/62yaisnk2a7di012sv01gvgbvrcy4m28-pulseaudio-11.0/bin/pulseaudio) owned by '1000' high priority at nice level -11.
Oct 16 12:59:49 ayanami.maher.fyi rtkit-daemon[1204]: Supervising 4 threads of 2 processes of 1 users.
Oct 16 12:59:49 ayanami.maher.fyi pulseaudio[24859]: Daemon already running.
Oct 16 12:59:49 ayanami.maher.fyi xsession[24845]: 27
Oct 16 12:59:49 ayanami.maher.fyi systemd[1141]: Reached target Current graphical user session.
Oct 16 12:59:49 ayanami.maher.fyi xsession[24845]: /nix/store/6nc3q6ghipnc8w9irn7zkcw5f84zc8wx-xsession: Window manager 'gnome3' not found.
Oct 16 12:59:49 ayanami.maher.fyi gnome-session[24869]: gnome-session-binary[24869]: WARNING: Could not parse desktop file devilspie.desktop or it references a not found TryExec binary
Oct 16 12:59:49 ayanami.maher.fyi gnome-session[24869]: gnome-session-binary[24869]: WARNING: Could not parse desktop file slack.desktop or it references a not found TryExec binary
Oct 16 12:59:49 ayanami.maher.fyi gnome-session[24869]: gnome-session-binary[24869]: CRITICAL: gsm_manager_set_phase: assertion 'GSM_IS_MANAGER (manager)' failed
Oct 16 12:59:49 ayanami.maher.fyi gnome-session-binary[24869]: CRITICAL: gsm_manager_set_phase: assertion 'GSM_IS_MANAGER (manager)' failed
Oct 16 12:59:49 ayanami.maher.fyi systemd[1141]: Stopped target Current graphical user session.
Oct 16 12:59:49 ayanami.maher.fyi pulseaudio[24756]: XIO:  fatal IO error 11 (Resource temporarily unavailable) on X server ":2"
Oct 16 12:59:49 ayanami.maher.fyi pulseaudio[24756]:       after 14 requests (6 known processed) with 0 events remaining.
Oct 16 12:59:49 ayanami.maher.fyi systemd[1141]: pulseaudio.service: Main process exited, code=exited, status=1/FAILURE
Oct 16 12:59:49 ayanami.maher.fyi systemd[1141]: pulseaudio.service: Unit entered failed state.
Oct 16 12:59:49 ayanami.maher.fyi bluetoothd[820]: Endpoint unregistered: sender=:1.186 path=/MediaEndpoint/A2DPSource
Oct 16 12:59:49 ayanami.maher.fyi bluetoothd[820]: Endpoint unregistered: sender=:1.186 path=/MediaEndpoint/A2DPSink
Oct 16 12:59:50 ayanami.maher.fyi gdm-password][24828]: pam_unix(gdm-password:session): session closed for user eqyiel
Oct 16 12:59:50 ayanami.maher.fyi gdm[24009]: GdmDisplay: display lasted 1.467381 seconds
Oct 16 12:59:50 ayanami.maher.fyi /nix/store/3aaalwlzws7nsikvx0vgzdm7zvrsayr1-gdm-3.24.2/libexec/gdm-x-session[24101]: (II) systemd-logind: got resume for 13:67
Oct 16 12:59:50 ayanami.maher.fyi /nix/store/3aaalwlzws7nsikvx0vgzdm7zvrsayr1-gdm-3.24.2/libexec/gdm-x-session[24101]: (II) systemd-logind: got resume for 13:64
--
Oct 16 13:02:32 ayanami.maher.fyi rtkit-daemon[1204]: Successfully made thread 25216 of process 25216 (/nix/store/62yaisnk2a7di012sv01gvgbvrcy4m28-pulseaudio-11.0/bin/pulseaudio) owned by '1000' high priority at nice level -11.
Oct 16 13:02:32 ayanami.maher.fyi rtkit-daemon[1204]: Supervising 4 threads of 2 processes of 1 users.
Oct 16 13:02:32 ayanami.maher.fyi pulseaudio[25216]: Daemon already running.
Oct 16 13:02:32 ayanami.maher.fyi xsession[25202]: 27
Oct 16 13:02:32 ayanami.maher.fyi systemd[1141]: Reached target Current graphical user session.
Oct 16 13:02:32 ayanami.maher.fyi xsession[25202]: /nix/store/6nc3q6ghipnc8w9irn7zkcw5f84zc8wx-xsession: Window manager 'gnome3' not found.
Oct 16 13:02:32 ayanami.maher.fyi gnome-session[25226]: gnome-session-binary[25226]: WARNING: Could not parse desktop file devilspie.desktop or it references a not found TryExec binary
Oct 16 13:02:32 ayanami.maher.fyi gnome-session[25226]: gnome-session-binary[25226]: WARNING: Could not parse desktop file slack.desktop or it references a not found TryExec binary
Oct 16 13:02:32 ayanami.maher.fyi gnome-session[25226]: gnome-session-binary[25226]: CRITICAL: gsm_manager_set_phase: assertion 'GSM_IS_MANAGER (manager)' failed
Oct 16 13:02:32 ayanami.maher.fyi gnome-session-binary[25226]: CRITICAL: gsm_manager_set_phase: assertion 'GSM_IS_MANAGER (manager)' failed
Oct 16 13:02:32 ayanami.maher.fyi systemd[1141]: Stopped target Current graphical user session.
Oct 16 13:02:32 ayanami.maher.fyi pulseaudio[25138]: XIO:  fatal IO error 11 (Resource temporarily unavailable) on X server ":2"
Oct 16 13:02:32 ayanami.maher.fyi pulseaudio[25138]:       after 14 requests (6 known processed) with 0 events remaining.
Oct 16 13:02:32 ayanami.maher.fyi bluetoothd[820]: Endpoint unregistered: sender=:1.231 path=/MediaEndpoint/A2DPSource
Oct 16 13:02:32 ayanami.maher.fyi bluetoothd[820]: Endpoint unregistered: sender=:1.231 path=/MediaEndpoint/A2DPSink
Oct 16 13:02:32 ayanami.maher.fyi systemd[1141]: pulseaudio.service: Main process exited, code=exited, status=1/FAILURE
Oct 16 13:02:32 ayanami.maher.fyi systemd[1141]: pulseaudio.service: Unit entered failed state.
Oct 16 13:02:33 ayanami.maher.fyi gdm-password][25182]: pam_unix(gdm-password:session): session closed for user eqyiel
Oct 16 13:02:33 ayanami.maher.fyi gdm[24009]: GdmDisplay: display lasted 1.228368 seconds
Oct 16 13:02:33 ayanami.maher.fyi /nix/store/3aaalwlzws7nsikvx0vgzdm7zvrsayr1-gdm-3.24.2/libexec/gdm-x-session[24101]: (II) systemd-logind: got resume for 13:67
Oct 16 13:02:33 ayanami.maher.fyi /nix/store/3aaalwlzws7nsikvx0vgzdm7zvrsayr1-gdm-3.24.2/libexec/gdm-x-session[24101]: (II) systemd-logind: got resume for 13:64
--
Oct 16 13:18:28 ayanami.maher.fyi rtkit-daemon[1204]: Successfully made thread 25798 of process 25798 (/nix/store/62yaisnk2a7di012sv01gvgbvrcy4m28-pulseaudio-11.0/bin/pulseaudio) owned by '1000' high priority at nice level -11.
Oct 16 13:18:28 ayanami.maher.fyi rtkit-daemon[1204]: Supervising 4 threads of 2 processes of 1 users.
Oct 16 13:18:28 ayanami.maher.fyi pulseaudio[25798]: Daemon already running.
Oct 16 13:18:28 ayanami.maher.fyi xsession[25784]: 27
Oct 16 13:18:28 ayanami.maher.fyi systemd[1141]: Reached target Current graphical user session.
Oct 16 13:18:28 ayanami.maher.fyi xsession[25784]: /nix/store/6nc3q6ghipnc8w9irn7zkcw5f84zc8wx-xsession: Window manager 'gnome3' not found.
Oct 16 13:18:29 ayanami.maher.fyi gnome-session[25808]: gnome-session-binary[25808]: WARNING: Could not parse desktop file devilspie.desktop or it references a not found TryExec binary
Oct 16 13:18:29 ayanami.maher.fyi gnome-session[25808]: gnome-session-binary[25808]: WARNING: Could not parse desktop file slack.desktop or it references a not found TryExec binary
Oct 16 13:18:29 ayanami.maher.fyi gnome-session[25808]: gnome-session-binary[25808]: CRITICAL: gsm_manager_set_phase: assertion 'GSM_IS_MANAGER (manager)' failed
Oct 16 13:18:29 ayanami.maher.fyi gnome-session-binary[25808]: CRITICAL: gsm_manager_set_phase: assertion 'GSM_IS_MANAGER (manager)' failed
Oct 16 13:18:29 ayanami.maher.fyi systemd[1141]: Stopped target Current graphical user session.
Oct 16 13:18:29 ayanami.maher.fyi pulseaudio[25254]: XIO:  fatal IO error 11 (Resource temporarily unavailable) on X server ":1"
Oct 16 13:18:29 ayanami.maher.fyi pulseaudio[25254]:       after 14 requests (6 known processed) with 0 events remaining.
Oct 16 13:18:29 ayanami.maher.fyi bluetoothd[820]: Endpoint unregistered: sender=:1.253 path=/MediaEndpoint/A2DPSource
Oct 16 13:18:29 ayanami.maher.fyi bluetoothd[820]: Endpoint unregistered: sender=:1.253 path=/MediaEndpoint/A2DPSink
Oct 16 13:18:29 ayanami.maher.fyi systemd[1141]: pulseaudio.service: Main process exited, code=exited, status=1/FAILURE
Oct 16 13:18:29 ayanami.maher.fyi systemd[1141]: pulseaudio.service: Unit entered failed state.
Oct 16 13:18:29 ayanami.maher.fyi gdm-autologin][25768]: pam_unix(gdm-autologin:session): session closed for user eqyiel
Oct 16 13:18:29 ayanami.maher.fyi gdm[25739]: GdmDisplay: display lasted 1.086666 seconds
Oct 16 13:18:29 ayanami.maher.fyi systemd-logind[958]: Removed session 12.
Oct 16 13:18:29 ayanami.maher.fyi systemd[1]: Created slice User Slice of gdm.
--
Oct 16 13:18:41 ayanami.maher.fyi rtkit-daemon[1204]: Successfully made thread 26036 of process 26036 (/nix/store/62yaisnk2a7di012sv01gvgbvrcy4m28-pulseaudio-11.0/bin/pulseaudio) owned by '1000' high priority at nice level -11.
Oct 16 13:18:41 ayanami.maher.fyi rtkit-daemon[1204]: Supervising 4 threads of 2 processes of 2 users.
Oct 16 13:18:41 ayanami.maher.fyi pulseaudio[26036]: Daemon already running.
Oct 16 13:18:41 ayanami.maher.fyi xsession[26022]: 27
Oct 16 13:18:41 ayanami.maher.fyi systemd[1141]: Reached target Current graphical user session.
Oct 16 13:18:41 ayanami.maher.fyi xsession[26022]: /nix/store/6nc3q6ghipnc8w9irn7zkcw5f84zc8wx-xsession: Window manager 'gnome3' not found.
Oct 16 13:18:42 ayanami.maher.fyi gnome-session[26046]: gnome-session-binary[26046]: WARNING: Could not parse desktop file devilspie.desktop or it references a not found TryExec binary
Oct 16 13:18:42 ayanami.maher.fyi gnome-session[26046]: gnome-session-binary[26046]: WARNING: Could not parse desktop file slack.desktop or it references a not found TryExec binary
Oct 16 13:18:42 ayanami.maher.fyi gnome-session[26046]: gnome-session-binary[26046]: CRITICAL: gsm_manager_set_phase: assertion 'GSM_IS_MANAGER (manager)' failed
Oct 16 13:18:42 ayanami.maher.fyi gnome-session-binary[26046]: CRITICAL: gsm_manager_set_phase: assertion 'GSM_IS_MANAGER (manager)' failed
Oct 16 13:18:42 ayanami.maher.fyi systemd[1141]: Stopped target Current graphical user session.
Oct 16 13:18:42 ayanami.maher.fyi pulseaudio[25837]: XIO:  fatal IO error 11 (Resource temporarily unavailable) on X server ":2"
Oct 16 13:18:42 ayanami.maher.fyi pulseaudio[25837]:       after 14 requests (6 known processed) with 0 events remaining.
Oct 16 13:18:42 ayanami.maher.fyi bluetoothd[820]: Endpoint unregistered: sender=:1.274 path=/MediaEndpoint/A2DPSource
Oct 16 13:18:42 ayanami.maher.fyi bluetoothd[820]: Endpoint unregistered: sender=:1.274 path=/MediaEndpoint/A2DPSink
Oct 16 13:18:42 ayanami.maher.fyi systemd[1141]: pulseaudio.service: Main process exited, code=exited, status=1/FAILURE
Oct 16 13:18:42 ayanami.maher.fyi systemd[1141]: pulseaudio.service: Unit entered failed state.
Oct 16 13:18:42 ayanami.maher.fyi gdm-password][26003]: pam_unix(gdm-password:session): session closed for user eqyiel
Oct 16 13:18:42 ayanami.maher.fyi gdm[25739]: GdmDisplay: display lasted 1.229223 seconds
Oct 16 13:18:42 ayanami.maher.fyi /nix/store/3aaalwlzws7nsikvx0vgzdm7zvrsayr1-gdm-3.24.2/libexec/gdm-x-session[25834]: (II) systemd-logind: got resume for 13:66
Oct 16 13:18:42 ayanami.maher.fyi /nix/store/3aaalwlzws7nsikvx0vgzdm7zvrsayr1-gdm-3.24.2/libexec/gdm-x-session[25834]: (II) systemd-logind: got resume for 13:67
```

I haven't gotten around to investigating all of this, but thank you for getting back to me - i just reached out because I remembered you had a similar problem. 😄
