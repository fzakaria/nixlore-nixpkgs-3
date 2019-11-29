From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway crashed after `nixos-rebuild switch`
Date: Fri, 29 Nov 2019 13:28:25 +0000
Message-ID: <74626.c559789990@nixpkgs.nixlore.dev>
In-Reply-To: <74626@nixpkgs.nixlore.dev>
References: <74626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74626#issuecomment-559789990
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used the following patch to figure out what's going on:
```diff
diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index 12a80a12d19..8c22cf7c0e1 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -220,6 +220,8 @@ while (my ($unit, $state) = each %{$activePrev}) {
                 # service unit has to be stopped before the socket can
                 # be restarted. The service will be started again on demand.
                 my $serviceUnit = $unitInfo->{'Unit'} // "$baseName.service";
+                print STDERR "Affected unit (socket):  $unit\n";
+                print STDERR "Affected unit (service): $serviceUnit\n";
                 $unitsToStop{$serviceUnit} = 1;
                 $unitsToStop{$unit} = 1;
                 $unitsToStart{$unit} = 1;
```

This gives the following output:
```
Affected unit (socket):  systemd-journald-dev-log.socket
Affected unit (service): systemd-journald-dev-log.service
Affected unit (socket):  avahi-daemon.socket
Affected unit (service): avahi-daemon.service
Affected unit (socket):  systemd-rfkill.socket
Affected unit (service): systemd-rfkill.service
Affected unit (socket):  systemd-udevd-kernel.socket
Affected unit (service): systemd-udevd-kernel.service
Affected unit (socket):  nix-daemon.socket
Affected unit (service): nix-daemon.service
Affected unit (socket):  systemd-udevd-control.socket
Affected unit (service): systemd-udevd-control.service
Affected unit (socket):  systemd-coredump.socket
Affected unit (service): systemd-coredump.service
Affected unit (socket):  cups.socket
Affected unit (service): cups.service
Affected unit (socket):  systemd-journald.socket
Affected unit (service): systemd-journald.service
Affected unit (socket):  dbus.socket
Affected unit (service): dbus.service
Affected unit (socket):  systemd-initctl.socket
Affected unit (service): systemd-initctl.service
Affected unit (socket):  systemd-journald-audit.socket
Affected unit (service): systemd-journald-audit.service
```
