From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't owerride wrapper
Date: Fri, 27 May 2016 09:26:46 +0000
Message-ID: <15743.c222101733@nixpkgs.nixlore.dev>
In-Reply-To: <15743@nixpkgs.nixlore.dev>
References: <15743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15743#issuecomment-222101733
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With first patch

```
building Nix...
building the system configuration...
error: while evaluating the attribute ‘buildCommand’ of the derivation ‘nixos-system-hackbook-16.09pre83955.cc41cb3’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:102:7:
while evaluating the attribute ‘sources’ of the derivation ‘etc’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/nixos/modules/system/etc/etc.nix:12:5:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute ‘source’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:74:45, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:287:9:
while evaluating the option `environment.etc.systemd/system.source':
while evaluating the attribute ‘mergedValue’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:314:5:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:314:32, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:314:19:
while evaluating ‘check’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/types.nix:106:15, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:315:10:
while evaluating the attribute ‘buildCommand’ of the derivation ‘system-units’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/pkgs/build-support/trivial-builders.nix:10:14:
while evaluating the attribute ‘text’ of the derivation ‘unit-dbus.service’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/pkgs/build-support/trivial-builders.nix:10:14:
while evaluating the attribute ‘text’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:74:45, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:287:9:
while evaluating the option `systemd.units.dbus.service.text':
while evaluating the attribute ‘isDefined’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:319:5:
while evaluating ‘filterOverrides’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:391:21, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:303:18:
while evaluating ‘concatMap’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/lists.nix:90:18, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:397:8:
while evaluating ‘concatMap’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/lists.nix:90:18, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:298:17:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:298:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:361:25, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:299:62:
while evaluating the attribute ‘value’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:199:48:
while evaluating the attribute ‘config.text’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:310:7:
while evaluating ‘commonUnitText’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:294:20, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:310:14:
while evaluating ‘attrsToSection’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/nixos/modules/system/boot/systemd-lib.nix:90:20, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:296:9:
while evaluating ‘mapAttrsToList’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/attrsets.nix:223:23, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/nixos/modules/system/boot/systemd-lib.nix:91:33:
while evaluating the attribute ‘unitConfig’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:74:45, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:287:9:
while evaluating the option `systemd.services.dbus.unitConfig':
while evaluating the attribute ‘mergedValue’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:314:5:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:314:32, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:314:19:
while evaluating ‘merge’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/types.nix:132:20, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:317:8:
while evaluating ‘mapAttrs’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/attrsets.nix:198:17, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/types.nix:133:9:
while evaluating ‘filterAttrs’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/attrsets.nix:115:23, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/types.nix:133:35:
while evaluating ‘concatMap’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/lists.nix:90:18, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/attrsets.nix:116:18:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/attrsets.nix:116:29, called from undefined position:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/types.nix:133:51, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/attrsets.nix:116:62:
while evaluating the attribute ‘X-Restart-Triggers’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/attrsets.nix:329:7:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/types.nix:133:86, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/attrsets.nix:329:15:
while evaluating the attribute ‘optionalValue’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:321:5:
while evaluating ‘filterOverrides’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:391:21, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:303:18:
while evaluating ‘concatMap’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/lists.nix:90:18, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:397:8:
while evaluating ‘concatMap’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/lists.nix:90:18, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:298:17:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:298:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:361:25, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:299:62:
while evaluating the attribute ‘value’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/types.nix:138:55:
while evaluating the attribute ‘X-Restart-Triggers’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:213:13:
while evaluating the attribute ‘buildCommand’ of the derivation ‘dbus-conf’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/nixos/modules/services/system/dbus.nix:24:5:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/types.nix:117:14, called from undefined position:
while evaluating the attribute ‘value’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:322:27:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:314:32, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:314:19:
while evaluating ‘check’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/types.nix:106:15, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:315:10:
while evaluating the attribute ‘pkgs’ of the derivation ‘system-path’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/pkgs/build-support/trivial-builders.nix:10:14:
while evaluating the attribute ‘environment.systemPackages’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:74:45, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:287:9:
while evaluating the option `environment.systemPackages':
while evaluating the attribute ‘mergedValue’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:314:5:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:314:32, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:314:19:
while evaluating ‘merge’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/types.nix:116:20, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:317:8:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/types.nix:117:35, called from undefined position:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/lists.nix:73:25, called from undefined position:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/types.nix:117:86, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/lists.nix:73:28:
while evaluating the attribute ‘optionalValue’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:321:5:
while evaluating ‘filterOverrides’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:391:21, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:303:18:
while evaluating ‘concatMap’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/lists.nix:90:18, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:397:8:
while evaluating ‘concatMap’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/lists.nix:90:18, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:298:17:
while evaluating anonymous function at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:298:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:361:25, called from /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/modules.nix:299:62:
while evaluating the attribute ‘value’ at /nix/store/w047lwmkb473y44jhnyflr5n59alhldv-nixos-16.09pre83955.cc41cb3/nixos/nixpkgs/lib/types.nix:121:38:
attribute ‘override’ missing, at /etc/nixos/configuration.nix:415:17
```
