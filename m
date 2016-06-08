From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't start gdm with gnome 3.20
Date: Wed, 08 Jun 2016 08:37:34 +0000
Message-ID: <16063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16063
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With gnome 3.20 activated in configuration.nix and commit a72aba8c30a8bc75e6350dc2d3efb279e38fb9b2, when I reboot, the screen alternates indefinitely between tty and black. I never saw GDM.

Here are some lines from journalctl:

``` journalctl
juin 08 10:17:01 luz3 systemd-journald[450]: Suppressed 3355 messages from /system.slice/display-manager.service
juin 08 10:17:01 luz3 gdm-Xorg-:0[1907]: (II) intel(0): EDID for output DP1
juin 08 10:17:01 luz3 systemd[1]: Created slice User Slice of gdm.
juin 08 10:17:01 luz3 systemd[1]: Starting User Manager for UID 132...
juin 08 10:17:01 luz3 systemd-logind[780]: New session c16 of user gdm.
juin 08 10:17:01 luz3 systemd[1913]: pam_unix(systemd-user:session): session opened for user gdm by (uid=0)
juin 08 10:17:01 luz3 kernel: audit: type=1006 audit(1465373821.589:180): pid=1913 uid=0 old-auid=4294967295 auid=132 old-ses=4294967295 ses
juin 08 10:17:01 luz3 systemd[1]: Started Session c16 of user gdm.
juin 08 10:17:01 luz3 systemd[1913]: ssh-agent.service: Cannot add dependency job, ignoring: Unit ssh-agent.service is masked.
juin 08 10:17:01 luz3 systemd[1913]: Reached target Paths.
juin 08 10:17:01 luz3 systemd[1913]: Listening on PulseAudio Socket.
juin 08 10:17:01 luz3 systemd[1913]: Reached target Sockets.
juin 08 10:17:01 luz3 systemd[1913]: Started Update timer for backintime.
juin 08 10:17:01 luz3 systemd[1913]: Reached target Timers.
juin 08 10:17:01 luz3 systemd[1913]: Reached target Basic System.
juin 08 10:17:01 luz3 systemd[1913]: Started Redshift colour temperature adjuster.
juin 08 10:17:01 luz3 systemd[1913]: Starting PulseAudio Server...
juin 08 10:17:01 luz3 systemd[1913]: Started Backup your data with backintime.
juin 08 10:17:01 luz3 redshift[1918]: Using method `randr'.
juin 08 10:17:01 luz3 systemd[1913]: Reached target Default.
juin 08 10:17:01 luz3 systemd[1913]: Startup finished in 266ms.
juin 08 10:17:01 luz3 audit[1]: SERVICE_START pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=user@132 comm="systemd" exe="/nix/store/d
juin 08 10:17:01 luz3 systemd[1]: Started User Manager for UID 132.
juin 08 10:17:01 luz3 kernel: audit: type=1130 audit(1465373821.859:181): pid=1 uid=0 auid=4294967295 ses=4294967295 msg='unit=user@132 comm
juin 08 10:17:01 luz3 /nix/store/8bv201z5lrvcjcvgridgbi9zzyvw27qa-gnome-session-3.20.1/bin/gnome-session[1931]: GLib-GIO-Message: Using the 
juin 08 10:17:02 luz3 org.a11y.Bus[1936]: GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared
juin 08 10:17:02 luz3 org.a11y.Bus[1936]: Activating service name='org.a11y.atspi.Registry'
juin 08 10:17:02 luz3 org.a11y.Bus[1936]: ** (process:1941): WARNING **: Failed to register client: GDBus.Error:org.freedesktop.DBus.Error.S
juin 08 10:17:02 luz3 org.a11y.Bus[1936]: Successfully activated service 'org.a11y.atspi.Registry'
juin 08 10:17:02 luz3 org.a11y.atspi.Registry[1945]: SpiRegistry daemon is running with well-known name - org.a11y.atspi.Registry
juin 08 10:17:02 luz3 gnome-session[1931]: gnome-session-binary[1931]: WARNING: Unable to find required component 'org.gnome.Shell'
juin 08 10:17:02 luz3 gnome-session-binary[1931]: WARNING: Unable to find required component 'org.gnome.Shell'
juin 08 10:17:02 luz3 gnome-session-binary[1931]: Entering running state
juin 08 10:17:02 luz3 gnome-session[1931]: ** (gnome-session-failed:1952): WARNING **: Cannot open display:
juin 08 10:17:03 luz3 systemd[1]: Stopping Session c16 of user gdm.
juin 08 10:17:03 luz3 systemd[1]: Stopped Session c16 of user gdm.
juin 08 10:17:03 luz3 systemd-logind[780]: Removed session c16.
juin 08 10:17:03 luz3 systemd[1]: Stopping User Manager for UID 132...
juin 08 10:17:03 luz3 systemd[1913]: Stopped target Default.

```

/cc @lethalman @NicolasPetton

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16063
