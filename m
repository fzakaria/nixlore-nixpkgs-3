From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stopping dbus during deploy is a disaster
Date: Wed, 29 Apr 2015 19:10:28 +0000
Message-ID: <7633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7633
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
epsilon> Installation finished. No error reported.
epsilon> stopping the following units: alsa-store.service, cron.service, dbus.service, get-vbox-nixops-client-key.service, kmod-static-nodes.service, network-setup.service, nscd.service, nt
pd.service, systemd-logind.service, systemd-modules-load.service, systemd-sysctl.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-settle.service, syst
emd-udev-trigger.service, systemd-udevd.service, systemd-vconsole-setup.service, virtualbox.service
epsilon> Warning: Stopping dbus.service, but it can still be activated by:
epsilon>   dbus.socket
epsilon> Warning: Stopping systemd-udevd.service, but it can still be activated by:
epsilon>   systemd-udevd-control.socket
epsilon>   systemd-udevd-kernel.socket
epsilon> NOT restarting the following changed units: dhcpcd.service, getty@tty1.service, systemd-journald.service, systemd-random-seed.service, systemd-remount-fs.service, systemd-tmpfiles-
setup.service, systemd-update-utmp.service, systemd-user-sessions.service, user@0.service
epsilon> activating the configuration...
epsilon> setting up /etc...
epsilon> removing obsolete symlink ‘/etc/fonts/conf.d/00-nixos.conf’...
epsilon> removing obsolete symlink ‘/etc/polkit-1/rules.d/10-nixos.rules’...
epsilon> removing obsolete symlink ‘/etc/pam.d/polkit-1’...
epsilon> warning: not applying UID change of user ‘nscd’
epsilon> warning: not applying UID change of user ‘ntp’
epsilon> warning: not applying UID change of user ‘sshd’
epsilon> removing user ‘polkituser’
epsilon> regenerating udev hardware database...
epsilon> restarting systemd...
epsilon> Failed to execute operation: Connection timed out
epsilon> Failed to execute operation: Connection timed out
^Cerror: interrupted
```

Possible fix below. Note that Debian for example never ever restarts dbus, it just suggests rebooting.
Of course one can restart dbus later manuaally.

``` diff
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 29c449d..45daa02 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -1052,6 +1052,7 @@ in

     systemd.services.systemd-remount-fs.restartIfChanged = false;
     systemd.services.systemd-journal-flush.restartIfChanged = false;
+    systemd.services.dbus.restartIfChanged = false;

   }
   (mkIf config.systemd.network.enable {
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7633
