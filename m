From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tlp says bluetooth is on
Date: Mon, 09 Nov 2015 13:32:03 +0000
Message-ID: <10921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10921
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tlp reports that bluetooth is activated on my computer:

```
$ sudo tlp stat
[...]
+++ Wireless
bluetooth = on
```

But nixos disagrees:

```
$ sudo nixos-option hardware.bluetooth.enable
[sudo] password for cassou: 
Value:
false

Default:
false

Description:

Whether to enable support for Bluetooth.
Declared by:
  "/home/cassou/nixpkgs/nixos/modules/services/hardware/bluetooth.nix"

Defined by:
  "/home/cassou/Documents/configuration/configuration.nix"
```

Gnome3 says `"No Bluetooth adapters found"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10921
