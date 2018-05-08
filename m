From: "nesnera" <nesnera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Doesn't work autologin with Gnome 3
Date: Tue, 08 May 2018 16:13:57 +0000
Message-ID: <40178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40178
X-GitHub-Login: nesnera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have set Gnome 3 for autologin, but it stays at black screen with blinking cursore when filled login GUI desapered.
Work around - manualy switch to tty2 (Ctrl+Alt+F2). Login GUI stays at tty7

### Steps to reproduce
There is [used configuration](https://gitlab.com/nesnera/nix_configs/blob/1cd58ed8c96e4a8603a8f04d993ca7b30d5d1314/paz_configuration.nix#L107)

## Technical details
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.03.132275.2352d46904d (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132275.2352d46904d"`
 - nixpkgs:  `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

journal:
```
kvě 07 12:30:27 nix11 gnome-session-binary[896]: WARNING: Application 'org.gnome.SettingsDaemon.Sound.desktop' killed by signal 15
kvě 07 12:30:27 nix11 gnome-session-binary[896]: WARNING: Application 'org.gnome.SettingsDaemon.XSettings.desktop' killed by signal 15
kvě 07 12:30:27 nix11 gnome-session[896]: gnome-session-binary[896]: WARNING: Application 'org.gnome.SettingsDaemon.XSettings.desktop' killed by signal 15
kvě 07 12:30:27 nix11 gnome-session[896]: gnome-session-binary[896]: WARNING: Application 'org.gnome.SettingsDaemon.A11ySettings.desktop' killed by signal 15
kvě 07 12:30:27 nix11 gnome-session[896]: gnome-session-binary[896]: WARNING: Application 'org.gnome.SettingsDaemon.Power.desktop' killed by signal 15
kvě 07 12:30:27 nix11 gnome-session-binary[896]: WARNING: Application 'org.gnome.SettingsDaemon.A11ySettings.desktop' killed by signal 15
kvě 07 12:30:27 nix11 .gnome-shell-wr[977]: gnome-shell: Fatal IO error 11 (Resource temporarily unavailable) on X server :0.
kvě 07 12:30:27 nix11 gnome-session-binary[896]: WARNING: Application 'org.gnome.SettingsDaemon.Power.desktop' killed by signal 15
kvě 07 12:30:27 nix11 gdm[752]: (gdm-display.c:1174):gdm_display_dispose: runtime check failed: (self->priv->status != GDM_DISPLAY_MANAGED)
kvě 07 12:30:27 nix11 gnome-session-binary[896]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
kvě 07 12:30:27 nix11 gnome-session[896]: gnome-session-binary[896]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
kvě 07 12:30:27 nix11 polkitd[770]: Unregistered Authentication Agent for unix-session:c1 (system bus name :1.19, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale cs_CZ.UTF-8) (disconnected f>
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (**) Option "fd" "36"
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) event4  - (II) Power Button: (II) device removed
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (**) Option "fd" "39"
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) event3  - (II) Power Button: (II) device removed
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (**) Option "fd" "40"
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) event0  - (II) Microsoft Microsoft 3-Button Mouse with IntelliEye(TM): (II) device removed
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (**) Option "fd" "41"
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) event1  - (II) HID 0566:3002: (II) device removed
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (**) Option "fd" "42"
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) event2  - (II) HID 0566:3002: (II) device removed
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (**) Option "fd" "43"
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) event7  - (II) VF0690 Live! Cam Socialize HD A: (II) device removed
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) UnloadModule: "libinput"
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) systemd-logind: releasing fd for 13:71
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) UnloadModule: "libinput"
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) systemd-logind: releasing fd for 13:66
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) UnloadModule: "libinput"
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) systemd-logind: releasing fd for 13:65
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) UnloadModule: "libinput"
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) systemd-logind: releasing fd for 13:64
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) UnloadModule: "libinput"
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) systemd-logind: releasing fd for 13:67
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) UnloadModule: "libinput"
kvě 07 12:30:27 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) systemd-logind: releasing fd for 13:68
kvě 07 12:30:28 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) NVIDIA(GPU-0): Deleting GPU-0
kvě 07 12:30:28 nix11 /nix/store/fvs2qfw77y42lx46aldys6i8hll2lyag-gdm-3.26.2.1/libexec/gdm-x-session[793]: (II) Server terminated successfully (0). Closing log file.
kvě 07 12:30:29 nix11 .gnome-shell-wr[1162]: Failed to create backend: Unable to open display ':0'
kvě 07 12:30:29 nix11 gnome-session[896]: gnome-session-binary[896]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
kvě 07 12:30:29 nix11 gnome-session-binary[896]: WARNING: App 'org.gnome.Shell.desktop' exited with code 1
kvě 07 12:30:29 nix11 gnome-session-binary[896]: Unrecoverable failure in required component org.gnome.Shell.desktop
kvě 07 12:30:29 nix11 gnome-session[896]: gnome-session-binary[896]: WARNING: App 'org.gnome.Shell.desktop' respawning too quickly
kvě 07 12:30:29 nix11 gnome-session-binary[896]: WARNING: App 'org.gnome.Shell.desktop' respawning too quickly
kvě 07 12:30:30 nix11 gnome-session-f[1168]: Cannot open display: 
kvě 07 12:30:30 nix11 systemd-logind[734]: Removed session c1.
kvě 07 12:30:30 nix11 systemd[1]: Stopping User Manager for UID 132...
kvě 07 12:30:30 nix11 systemd[786]: Stopped target Default.
kvě 07 12:30:30 nix11 systemd[786]: Stopping D-Bus User Message Bus...
kvě 07 12:30:30 nix11 systemd[786]: Stopping Sound Service...
kvě 07 12:30:30 nix11 systemd[786]: Stopping Accessibility services bus...
kvě 07 12:30:30 nix11 systemd[786]: Stopped D-Bus User Message Bus.
kvě 07 12:30:30 nix11 systemd[786]: Stopped Accessibility services bus.
kvě 07 12:30:30 nix11 systemd[786]: Stopped Sound Service.
kvě 07 12:30:30 nix11 systemd[786]: Stopped target Basic System.
kvě 07 12:30:30 nix11 systemd[786]: Stopped target Paths.
kvě 07 12:30:30 nix11 systemd[786]: Stopped target Timers.
kvě 07 12:30:30 nix11 systemd[786]: Stopped target Sockets.
kvě 07 12:30:30 nix11 systemd[786]: Closed D-Bus User Message Bus Socket.
kvě 07 12:30:30 nix11 systemd[786]: Closed Sound System.
kvě 07 12:30:30 nix11 systemd[786]: Reached target Shutdown.
kvě 07 12:30:30 nix11 systemd[786]: Starting Exit the Session...
kvě 07 12:30:30 nix11 systemd[786]: Received SIGRTMIN+24 from PID 1169 (/nix/store/cb3s).
kvě 07 12:30:30 nix11 systemd[787]: pam_unix(systemd-user:session): session closed for user gdm
kvě 07 12:30:30 nix11 systemd[1]: Stopped User Manager for UID 132.
kvě 07 12:30:30 nix11 systemd[1]: Removed slice User Slice of gdm.
kvě 07 12:30:37 nix11 acpid[707]: client 796[132:132] has disconnected
kvě 07 12:30:37 nix11 acpid[707]: client 796[132:132] has disconnected
kvě 07 12:30:39 nix11 dbus[716]: [system] Failed to activate service 'org.freedesktop.PackageKit': timed out
```

@jtojnar, @hedning

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40178
