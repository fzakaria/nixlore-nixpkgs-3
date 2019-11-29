From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway crashed after `nixos-rebuild switch`
Date: Fri, 29 Nov 2019 13:36:00 +0000
Message-ID: <74626.c559792116@nixpkgs.nixlore.dev>
In-Reply-To: <74626@nixpkgs.nixlore.dev>
References: <74626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74626#issuecomment-559792116
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dbus.socket` didn't change, the following might be useful as well:

```diff
diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
index 12a80a12d19..943ee547617 100644
--- a/nixos/modules/system/activation/switch-to-configuration.pl
+++ b/nixos/modules/system/activation/switch-to-configuration.pl
@@ -220,6 +220,9 @@ while (my ($unit, $state) = each %{$activePrev}) {
                 # service unit has to be stopped before the socket can
                 # be restarted. The service will be started again on demand.
                 my $serviceUnit = $unitInfo->{'Unit'} // "$baseName.service";
+                print STDERR "Affected unit files:  $prevUnitFile -> $newUnitFile\n";
+                print STDERR "Affected unit (socket):  $unit\n";
+                print STDERR "Affected unit (service): $serviceUnit\n";
                 $unitsToStop{$serviceUnit} = 1;
                 $unitsToStop{$unit} = 1;
                 $unitsToStart{$unit} = 1;
```

Relevant output:
```
Affected unit files:  /etc/systemd/system/dbus.socket -> /nix/store/kai0jqnk56zcky086f1y4kr6cwyvvrga-nixos-system-quorra-20.03.git.0ee0489/etc/systemd/system/dbus.socket
Affected unit (socket):  dbus.socket
Affected unit (service): dbus.service
```

```shell
$ sha256sum /etc/systemd/system/dbus.socket /nix/store/kai0jqnk56zcky086f1y4kr6cwyvvrga-nixos-system-quorra-20.03.git.0ee0489/etc/systemd/system/dbus.socket
e05359bbdc083b8db2b49542b26429166b5e13367a63668a4e8ff8a1b496f7ae  /etc/systemd/system/dbus.socket
e05359bbdc083b8db2b49542b26429166b5e13367a63668a4e8ff8a1b496f7ae  /nix/store/kai0jqnk56zcky086f1y4kr6cwyvvrga-nixos-system-quorra-20.03.git.0ee0489/etc/systemd/system/dbus.socket
```

So `fingerprintUnit($prevUnitFile) ne fingerprintUnit($newUnitFile)` seems interesting as well (as an additional problem).
