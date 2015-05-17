From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: novaImage: infinite recursion when using nix-build (nixos-unstable)
Date: Sun, 17 May 2015 17:44:08 +0000
Message-ID: <7869.c102826623@nixpkgs.nixlore.dev>
In-Reply-To: <7869@nixpkgs.nixlore.dev>
References: <7869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7869#issuecomment-102826623
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright! I used the `issue-7272` branch of your repo. 

Here's the output of the same command but using your repo instead of the systems `nixpkgs`:

```
error: while evaluating the attribute ‘exportReferencesGraph’ of the derivation ‘nova-image’ at "/home/zed/development/nix/nixpkgs-2/pkgs/build-support/trivial-builders.nix":10:14:
while evaluating the attribute ‘system.build.toplevel’ at "/home/zed/development/nix/nixpkgs-2/nixos/modules/system/activation/top-level.nix":228:5:
while evaluating ‘fold’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":20:19, called from "/home/zed/development/nix/nixpkgs-2/nixos/modules/system/activation/top-level.nix":122:12:
while evaluating ‘fold'’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":23:15, called from "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":27:8:
while evaluating ‘showWarnings’ at "/home/zed/development/nix/nixpkgs-2/nixos/modules/system/activation/top-level.nix":91:18, called from "/home/zed/development/nix/nixpkgs-2/nixos/modules/system/activation/top-level.nix":98:16:
while evaluating ‘fold’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":20:19, called from "/home/zed/development/nix/nixpkgs-2/nixos/modules/system/activation/top-level.nix":91:23:
while evaluating ‘fold'’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":23:15, called from "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":27:8:
while evaluating the attribute ‘warnings’ at "/home/zed/development/nix/nixpkgs-2/lib/attrsets.nix":135:44:
while evaluating anonymous function at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":70:45, called from "/home/zed/development/nix/nixpkgs-2/lib/attrsets.nix":135:52:
while evaluating the attribute ‘value’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":290:9:
while evaluating the option `warnings':
while evaluating ‘id’ at "/home/zed/development/nix/nixpkgs-2/lib/trivial.nix":4:8, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":288:15:
while evaluating the attribute ‘isDefined’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":322:9:
while evaluating ‘processOrder’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":308:26, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":314:11:
while evaluating ‘fold’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":20:19, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":310:16:
while evaluating ‘fold'’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":23:15, called from "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":27:8:
while evaluating ‘processOverride’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":305:29, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":314:25:
while evaluating ‘filterOverrides’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":393:21, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":305:35:
while evaluating ‘concatMap’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":54:18, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":400:8:
while evaluating ‘processIfAndMerge’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":300:31, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":314:42:
while evaluating ‘concatMap’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":54:18, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":300:37:
while evaluating anonymous function at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":300:48, called from undefined position:
while evaluating ‘dischargeProperties’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":363:25, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":301:64:
while evaluating the attribute ‘value’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":210:48:
while evaluating the attribute ‘config."${name}"’ at "/home/zed/development/nix/nixpkgs-2/nixos/modules/system/boot/systemd.nix":596:5:
while evaluating anonymous function at "/home/zed/development/nix/nixpkgs-2/lib/attrsets.nix":160:10, called from undefined position:
while evaluating anonymous function at "/home/zed/development/nix/nixpkgs-2/nixos/modules/system/boot/systemd.nix":596:51, called from "/home/zed/development/nix/nixpkgs-2/lib/attrsets.nix":160:16:
while evaluating ‘optional’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":105:20, called from "/home/zed/development/nix/nixpkgs-2/nixos/modules/system/boot/systemd.nix":597:7:
while evaluating the attribute ‘serviceConfig.Type’ at "/home/zed/development/nix/nixpkgs-2/lib/attrsets.nix":135:44:
while evaluating anonymous function at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":70:45, called from "/home/zed/development/nix/nixpkgs-2/lib/attrsets.nix":135:52:
while evaluating the attribute ‘value’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":290:9:
while evaluating the option `systemd.services.console-getty.serviceConfig':
while evaluating ‘id’ at "/home/zed/development/nix/nixpkgs-2/lib/trivial.nix":4:8, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":288:15:
while evaluating the attribute ‘mergedValue’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":317:9:
while evaluating ‘fold’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":20:19, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":317:23:
while evaluating ‘fold'’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":23:15, called from "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":27:8:
while evaluating anonymous function at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":317:34, called from "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":26:14:
while evaluating ‘fold'’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":23:15, called from "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":26:34:
while evaluating ‘merge’ at "/home/zed/development/nix/nixpkgs-2/lib/types.nix":130:20, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":320:12:
while evaluating ‘mapAttrs’ at "/home/zed/development/nix/nixpkgs-2/lib/attrsets.nix":134:17, called from "/home/zed/development/nix/nixpkgs-2/lib/types.nix":131:9:
while evaluating ‘filterAttrs’ at "/home/zed/development/nix/nixpkgs-2/lib/attrsets.nix":78:23, called from "/home/zed/development/nix/nixpkgs-2/lib/types.nix":131:35:
while evaluating ‘fold’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":20:19, called from "/home/zed/development/nix/nixpkgs-2/lib/attrsets.nix":79:18:
while evaluating ‘fold'’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":23:15, called from "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":27:8:
while evaluating anonymous function at "/home/zed/development/nix/nixpkgs-2/lib/attrsets.nix":79:27, called from "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":26:14:
while evaluating anonymous function at "/home/zed/development/nix/nixpkgs-2/lib/types.nix":131:51, called from "/home/zed/development/nix/nixpkgs-2/lib/attrsets.nix":79:55:
while evaluating the attribute ‘"${n}"’ at "/home/zed/development/nix/nixpkgs-2/lib/attrsets.nix":235:7:
while evaluating anonymous function at "/home/zed/development/nix/nixpkgs-2/lib/types.nix":131:86, called from "/home/zed/development/nix/nixpkgs-2/lib/attrsets.nix":235:15:
while evaluating the attribute ‘optionalValue’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":323:9:
while evaluating ‘processOrder’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":308:26, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":314:11:
while evaluating ‘fold’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":20:19, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":310:16:
while evaluating ‘fold'’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":23:15, called from "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":27:8:
while evaluating ‘processOverride’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":305:29, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":314:25:
while evaluating ‘filterOverrides’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":393:21, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":305:35:
while evaluating ‘concatMap’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":54:18, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":400:8:
while evaluating ‘processIfAndMerge’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":300:31, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":314:42:
while evaluating ‘concatMap’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":54:18, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":300:37:
while evaluating anonymous function at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":300:48, called from undefined position:
while evaluating ‘dischargeProperties’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":363:25, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":301:64:
while evaluating the attribute ‘value’ at "/home/zed/development/nix/nixpkgs-2/lib/types.nix":136:55:
while evaluating the attribute ‘"${name}"’ at "/home/zed/development/nix/nixpkgs-2/nixos/modules/services/ttys/agetty.nix":81:9:
while evaluating ‘gettyCmd’ at "/home/zed/development/nix/nixpkgs-2/nixos/modules/services/ttys/agetty.nix":60:16, called from "/home/zed/development/nix/nixpkgs-2/nixos/modules/services/ttys/agetty.nix":81:35:
while evaluating ‘optionalString’ at "/home/zed/development/nix/nixpkgs-2/lib/strings.nix":59:26, called from "/home/zed/development/nix/nixpkgs-2/nixos/modules/services/ttys/agetty.nix":59:20:
while evaluating the attribute ‘services.mingetty.autologinUser’ at "/home/zed/development/nix/nixpkgs-2/lib/attrsets.nix":135:44:
while evaluating anonymous function at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":70:45, called from "/home/zed/development/nix/nixpkgs-2/lib/attrsets.nix":135:52:
while evaluating ‘yieldConfig’ at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":69:29, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":72:16:
while evaluating ‘fold’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":20:19, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":75:11:
while evaluating ‘fold'’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":23:15, called from "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":27:8:
while evaluating anonymous function at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":75:20, called from "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":26:14:
while evaluating ‘fold’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":20:19, called from "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":76:13:
while evaluating ‘fold'’ at "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":23:15, called from "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":27:8:
while evaluating anonymous function at "/home/zed/development/nix/nixpkgs-2/lib/modules.nix":76:25, called from "/home/zed/development/nix/nixpkgs-2/lib/lists.nix":26:14:
The option `services.mingetty.ttys' defined in `/nix/store/qqswf4rrvnjbvsq2i770x9x4mmf0pgp2-modules/virtualisation/nova-image.nix' does not exist.

```
