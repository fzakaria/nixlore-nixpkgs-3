From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome online accounts segfaults when adding my google account
Date: Sun, 12 Jun 2016 15:15:01 +0000
Message-ID: <15531.c225442078@nixpkgs.nixlore.dev>
In-Reply-To: <15531@nixpkgs.nixlore.dev>
References: <15531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15531#issuecomment-225442078
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

however as soon as i exit it, things go back to being broken, it somehow doesnt seem to autostart

is there perhaps an issue with service-activation

btw, 

```
# nixos-rebuild build --show-trace
building Nix...
building the system configuration...
error: while evaluating the attribute ‘config.system.build.toplevel’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:246:5:
while evaluating ‘fold’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/lists.nix:20:19, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:127:12:
while evaluating ‘fold'’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/lists.nix:23:15, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/lists.nix:27:8:
while evaluating ‘showWarnings’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:93:18, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:100:16:
while evaluating ‘fold’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/lists.nix:20:19, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/nixos/modules/system/activation/top-level.nix:93:23:
while evaluating ‘fold'’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/lists.nix:23:15, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/lists.nix:27:8:
while evaluating the attribute ‘warnings’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/attrsets.nix:165:44:
while evaluating anonymous function at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:74:45, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/attrsets.nix:165:52:
while evaluating the attribute ‘value’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:287:9:
while evaluating the option `warnings':
while evaluating the attribute ‘isDefined’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:319:5:
while evaluating ‘filterOverrides’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:391:21, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:303:18:
while evaluating ‘concatMap’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/lists.nix:62:18, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:397:8:
while evaluating ‘concatMap’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/lists.nix:62:18, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:298:17:
while evaluating anonymous function at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:298:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:361:25, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:299:62:
while evaluating the attribute ‘value’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:199:48:
while evaluating the attribute ‘config.warnings’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:622:5:
while evaluating anonymous function at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/attrsets.nix:190:10, called from undefined position:
while evaluating anonymous function at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:622:51, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/attrsets.nix:190:16:
while evaluating ‘optional’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/lists.nix:113:20, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix:623:7:
while evaluating the attribute ‘serviceConfig.Type’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/attrsets.nix:165:44:
while evaluating anonymous function at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:74:45, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/attrsets.nix:165:52:
while evaluating the attribute ‘value’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:287:9:
while evaluating the option `systemd.services.display-manager.serviceConfig':
while evaluating the attribute ‘isDefined’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:319:5:
while evaluating ‘filterOverrides’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:391:21, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:303:18:
while evaluating ‘concatMap’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/lists.nix:62:18, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:397:8:
while evaluating ‘concatMap’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/lists.nix:62:18, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:298:17:
while evaluating anonymous function at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:298:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:361:25, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:299:62:
while evaluating the attribute ‘condition’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:437:14:
while evaluating the attribute ‘condition’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:437:14:
while evaluating the attribute ‘script’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/attrsets.nix:165:44:
while evaluating anonymous function at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:74:45, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/attrsets.nix:165:52:
while evaluating the attribute ‘value’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:287:9:
while evaluating the option `systemd.services.display-manager.script':
while evaluating the attribute ‘isDefined’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:319:5:
while evaluating ‘filterOverrides’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:391:21, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:303:18:
while evaluating ‘concatMap’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/lists.nix:62:18, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:397:8:
while evaluating ‘concatMap’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/lists.nix:62:18, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:298:17:
while evaluating anonymous function at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:298:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:361:25, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:299:62:
while evaluating the attribute ‘value’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:199:48:
while evaluating the attribute ‘config.script’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/nixos/modules/services/x11/xserver.nix:521:9:
while evaluating the attribute ‘displayManager.job.execCmd’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/attrsets.nix:165:44:
while evaluating anonymous function at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:74:45, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/attrsets.nix:165:52:
while evaluating the attribute ‘value’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:287:9:
while evaluating the option `services.xserver.displayManager.job.execCmd':
while evaluating the attribute ‘isDefined’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:319:5:
while evaluating ‘filterOverrides’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:391:21, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:303:18:
while evaluating ‘concatMap’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/lists.nix:62:18, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:397:8:
while evaluating ‘concatMap’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/lists.nix:62:18, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:298:17:
while evaluating anonymous function at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:298:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:361:25, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:299:62:
while evaluating ‘dischargeProperties’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:361:25, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:366:9:
while evaluating the attribute ‘content’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:437:14:
while evaluating the attribute ‘execCmd’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/nixos/modules/services/x11/display-managers/gdm.nix:104:9:
while evaluating the attribute ‘environment.gnome3.packageSet’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/attrsets.nix:165:44:
while evaluating anonymous function at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:74:45, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/attrsets.nix:165:52:
while evaluating the attribute ‘value’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:287:9:
while evaluating the option `environment.gnome3.packageSet':
while evaluating ‘apply’ at /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/nixos/modules/services/x11/desktop-managers/gnome3.nix:69:15, called from /nix/store/0p8q99s05g7f8mylk5h79ki94y7xlgyd-nixos-16.03/nixos/nixpkgs/lib/modules.nix:282:11:
while evaluating the attribute ‘gnome3’ at /etc/nixos/modules/convenience.nix:6:5:
attribute ‘gnome3_20’ missing, at /etc/nixos/modules/convenience.nix:6:14
```
