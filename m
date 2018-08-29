From: "mfossen" <mfossen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enabling systemd.network leads to "cannot compare an integer with a string"
Date: Wed, 29 Aug 2018 00:32:43 +0000
Message-ID: <45724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45724
X-GitHub-Login: mfossen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
error: while evaluating the attribute 'activationScript' of the derivation 'nixos-system-nixos-18.09pre149415.8395f9aa85e' at /nix/store/zxwfs5njhjxdvphmryqmndazpm4mm4v4-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:175:11:
while evaluating the attribute 'system.activationScripts.script' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:62:9:
while evaluating 'textClosureMap' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings-with-deps.nix:70:35, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:83:18:
while evaluating 'id' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/trivial.nix:12:8, called from undefined position:
while evaluating the attribute 'text' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activation-script.nix:9:5:
while evaluating the attribute 'text' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/strings-with-deps.nix:77:38:
while evaluating the attribute 'sources' of the derivation 'etc' at /nix/store/zxwfs5njhjxdvphmryqmndazpm4mm4v4-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:175:11:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute 'source' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:200:46:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:75:45, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:200:54:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:312:9:
while evaluating the option `environment.etc.systemd/system.source':
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:345:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:345:32, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:345:19:
while evaluating 'check' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:237:15, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:346:10:
while evaluating the attribute 'buildCommand' of the derivation 'system-units' at /nix/store/zxwfs5njhjxdvphmryqmndazpm4mm4v4-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:175:11:
while evaluating the attribute 'text' of the derivation 'unit-systemd-networkd.service' at /nix/store/zxwfs5njhjxdvphmryqmndazpm4mm4v4-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:175:11:
while evaluating the attribute 'text' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:200:46:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:75:45, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:200:54:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:312:9:
while evaluating the option `systemd.units.systemd-networkd.service.text':
while evaluating the attribute 'isDefined' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:350:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:338:9:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:434:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:103:41, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:434:16:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:103:41, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:324:17:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:324:28, called from undefined position:
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:392:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:325:62:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:216:48:
while evaluating the attribute 'config.text' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd.nix:314:7:
while evaluating 'commonUnitText' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd.nix:298:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd.nix:314:14:
while evaluating 'attrsToSection' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd-lib.nix:97:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd.nix:300:9:
while evaluating 'mapAttrsToList' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:224:23, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd-lib.nix:98:33:
while evaluating the attribute 'unitConfig' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:200:46:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:75:45, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:200:54:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:312:9:
while evaluating the option `systemd.services.systemd-networkd.unitConfig':
while evaluating the attribute 'isDefined' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:350:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:338:9:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:434:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:103:41, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:434:16:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:103:41, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:324:17:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:324:28, called from undefined position:
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:392:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:325:62:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:216:48:
while evaluating the attribute 'config.unitConfig' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd.nix:197:7:
while evaluating 'optionalAttrs' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:322:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd.nix:214:12:
while evaluating the attribute 'restartTriggers' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:200:46:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:75:45, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:200:54:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:312:9:
while evaluating the option `systemd.services.systemd-networkd.restartTriggers':
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:345:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:345:32, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:345:19:
while evaluating 'merge' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:248:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:348:8:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:249:35, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:95:29, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:251:23, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:95:32:
while evaluating the attribute 'optionalValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:352:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:338:9:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:434:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:103:41, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:434:16:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:103:41, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:324:17:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:324:28, called from undefined position:
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:392:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:325:62:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:255:40:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/networkd.nix:846:30, called from undefined position:
while evaluating the attribute 'source' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/networkd.nix:784:5:
while evaluating the attribute 'text' of the derivation 'unit-enp4s0.link' at /nix/store/zxwfs5njhjxdvphmryqmndazpm4mm4v4-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:175:11:
while evaluating the attribute 'text' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:200:46:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:75:45, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:200:54:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:312:9:
while evaluating the option `systemd.network.units.enp4s0.link.text':
while evaluating the attribute 'isDefined' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:350:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:338:9:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:434:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:103:41, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:434:16:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:103:41, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:324:17:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:324:28, called from undefined position:
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:392:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:325:62:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:216:48:
while evaluating the attribute 'config.text' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/networkd.nix:674:7:
while evaluating 'attrsToSection' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd-lib.nix:97:20, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/networkd.nix:677:13:
while evaluating 'mapAttrsToList' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:224:23, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd-lib.nix:98:33:
while evaluating the attribute 'linkConfig' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:200:46:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:75:45, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:200:54:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:312:9:
while evaluating the option `systemd.network.links.enp4s0.linkConfig':
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:345:5:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:345:32, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:345:19:
while evaluating 'check' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:469:55, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:346:10:
while evaluating 'checkUnitConfig' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd-lib.nix:81:36, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/types.nix:469:78:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:103:41, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd-lib.nix:88:14:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/systemd-lib.nix:88:25, called from undefined position:
while evaluating 'range' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/lists.nix:232:18, called from /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/networkd.nix:33:6:
cannot compare an integer with a string
```

### Steps to reproduce
set `systemd.network.enable = true` in `configuration.nix` and run `nixos-rebuild --upgrade boot`


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.0, NixOS, 18.09pre149415.8395f9aa85e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos"`
 - channels(mitch): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45724
