From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Infinite recursion after updating to 17.03
Date: Tue, 21 Mar 2017 14:54:46 +0000
Message-ID: <24170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24170
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to update to NixOS 17.03, I am getting an infinite recursion while evaluating the configuration of my Raspberry Pi machine:

```
error: while evaluating the attribute ‘keys’ at /backup/nix/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /backup/nix/nixpkgs/lib/options.nix:117:41, called from /backup/nix/nixpkgs/lib/attrsets.nix:199:52:
while evaluating ‘scrubOptionValue’ at /backup/nix/nixpkgs/lib/options.nix:113:22, called from /backup/nix/nixpkgs/lib/options.nix:117:44:
while evaluating ‘isDerivation’ at /backup/nix/nixpkgs/lib/attrsets.nix:295:18, called from /backup/nix/nixpkgs/lib/options.nix:114:8:
while evaluating the attribute ‘keys’ at /nixdev/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /nixdev/nixpkgs/lib/modules.nix:75:45, called from /nixdev/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /nixdev/nixpkgs/lib/modules.nix:300:9:
while evaluating the option `deployment.keys':
while evaluating the attribute ‘isDefined’ at /nixdev/nixpkgs/lib/modules.nix:332:5:
while evaluating ‘filterOverrides’ at /nixdev/nixpkgs/lib/modules.nix:407:21, called from /nixdev/nixpkgs/lib/modules.nix:316:18:
while evaluating ‘concatMap’ at /nixdev/nixpkgs/lib/lists.nix:79:18, called from /nixdev/nixpkgs/lib/modules.nix:413:8:
while evaluating ‘concatMap’ at /nixdev/nixpkgs/lib/lists.nix:79:18, called from /nixdev/nixpkgs/lib/modules.nix:311:17:
while evaluating anonymous function at /nixdev/nixpkgs/lib/modules.nix:311:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /nixdev/nixpkgs/lib/modules.nix:374:25, called from /nixdev/nixpkgs/lib/modules.nix:312:62:
while evaluating the attribute ‘value’ at /nixdev/nixpkgs/lib/modules.nix:204:48:
while evaluating the attribute ‘config.keys’ at /nix/store/bkkxf39jic9z29s9irh7z1inx56vmgxz-nixops-1.5/share/nix/nixops/auto-luks.nix:134:5:
while evaluating the module argument `utils' in "/nix/store/bkkxf39jic9z29s9irh7z1inx56vmgxz-nixops-1.5/share/nix/nixops/auto-luks.nix":
while evaluating the attribute ‘_module.args.utils’ at /nixdev/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /nixdev/nixpkgs/lib/modules.nix:75:45, called from /nixdev/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /nixdev/nixpkgs/lib/modules.nix:300:9:
while evaluating the option `_module.args':
while evaluating the attribute ‘mergedValue’ at /nixdev/nixpkgs/lib/modules.nix:327:5:
while evaluating anonymous function at /nixdev/nixpkgs/lib/modules.nix:327:32, called from /nixdev/nixpkgs/lib/modules.nix:327:19:
while evaluating ‘merge’ at /nixdev/nixpkgs/lib/types.nix:201:20, called from /nixdev/nixpkgs/lib/modules.nix:330:8:
while evaluating ‘mapAttrs’ at /nixdev/nixpkgs/lib/attrsets.nix:198:17, called from /nixdev/nixpkgs/lib/types.nix:202:9:
while evaluating ‘filterAttrs’ at /nixdev/nixpkgs/lib/attrsets.nix:115:23, called from /nixdev/nixpkgs/lib/types.nix:202:35:
while evaluating ‘concatMap’ at /nixdev/nixpkgs/lib/lists.nix:79:18, called from /nixdev/nixpkgs/lib/attrsets.nix:116:18:
while evaluating anonymous function at /nixdev/nixpkgs/lib/attrsets.nix:116:29, called from undefined position:
while evaluating anonymous function at /nixdev/nixpkgs/lib/types.nix:202:51, called from /nixdev/nixpkgs/lib/attrsets.nix:116:62:
while evaluating the attribute ‘pkgs’ at /nixdev/nixpkgs/lib/attrsets.nix:334:7:
while evaluating anonymous function at /nixdev/nixpkgs/lib/types.nix:202:86, called from /nixdev/nixpkgs/lib/attrsets.nix:334:15:
while evaluating the attribute ‘optionalValue’ at /nixdev/nixpkgs/lib/modules.nix:334:5:
while evaluating ‘filterOverrides’ at /nixdev/nixpkgs/lib/modules.nix:407:21, called from /nixdev/nixpkgs/lib/modules.nix:316:18:
while evaluating ‘concatMap’ at /nixdev/nixpkgs/lib/lists.nix:79:18, called from /nixdev/nixpkgs/lib/modules.nix:413:8:
while evaluating ‘concatMap’ at /nixdev/nixpkgs/lib/lists.nix:79:18, called from /nixdev/nixpkgs/lib/modules.nix:311:17:
while evaluating anonymous function at /nixdev/nixpkgs/lib/modules.nix:311:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /nixdev/nixpkgs/lib/modules.nix:374:25, called from /nixdev/nixpkgs/lib/modules.nix:312:62:
while evaluating the attribute ‘value’ at /nixdev/nixpkgs/lib/types.nix:207:55:
while evaluating the attribute ‘pkgs’ at /nixdev/nixpkgs/nixos/modules/misc/nixpkgs.nix:100:5:
while evaluating anonymous function at /backup/nix/nixpkgs/pkgs/top-level/impure.nix:15:1, called from /nixdev/nixpkgs/nixos/modules/misc/nixpkgs.nix:100:25:
while evaluating anonymous function at /backup/nix/nixpkgs/pkgs/top-level/default.nix:20:1, called from /backup/nix/nixpkgs/pkgs/top-level/impure.nix:63:1:
while evaluating anonymous function at /backup/nix/nixpkgs/pkgs/stdenv/booter.nix:42:1, called from /backup/nix/nixpkgs/pkgs/top-level/default.nix:93:10:
while evaluating ‘fold’ at /backup/nix/nixpkgs/lib/lists.nix:29:19, called from /backup/nix/nixpkgs/pkgs/stdenv/booter.nix:73:4:
while evaluating ‘fold'’ at /backup/nix/nixpkgs/lib/lists.nix:32:15, called from /backup/nix/nixpkgs/lib/lists.nix:36:8:
while evaluating ‘folder’ at /backup/nix/nixpkgs/pkgs/stdenv/booter.nix:58:22, called from /backup/nix/nixpkgs/lib/lists.nix:35:14:
while evaluating ‘allPackages’ at /backup/nix/nixpkgs/pkgs/top-level/default.nix:83:17, called from /backup/nix/nixpkgs/pkgs/stdenv/booter.nix:69:10:
while evaluating anonymous function at /backup/nix/nixpkgs/pkgs/top-level/stage.nix:12:1, called from /backup/nix/nixpkgs/pkgs/top-level/default.nix:83:26:
while evaluating ‘fix’ at /backup/nix/nixpkgs/lib/trivial.nix:29:9, called from /backup/nix/nixpkgs/pkgs/top-level/stage.nix:150:3:
while evaluating ‘extends’ at /backup/nix/nixpkgs/lib/trivial.nix:54:24, called from /backup/nix/nixpkgs/lib/trivial.nix:29:20:
while evaluating ‘extends’ at /backup/nix/nixpkgs/lib/trivial.nix:54:24, called from /backup/nix/nixpkgs/lib/trivial.nix:54:42:
while evaluating ‘stdenvOverrides’ at /backup/nix/nixpkgs/pkgs/top-level/stage.nix:121:27, called from /backup/nix/nixpkgs/lib/trivial.nix:54:67:
while evaluating the attribute ‘stdenv.overrides’ at /backup/nix/nixpkgs/pkgs/top-level/stage.nix:100:5:
while evaluating ‘optionalAttrs’ at /backup/nix/nixpkgs/lib/attrsets.nix:321:25, called from /backup/nix/nixpkgs/pkgs/top-level/stage.nix:102:10:
while evaluating the module argument `pkgs' in "/backup/root/src/wizynet/config-tvrasp.nix":
while evaluating the attribute ‘_module.args.pkgs’ at /nixdev/nixpkgs/lib/attrsets.nix:199:44:
infinite recursion encountered, at undefined position
error: evaluation of the deployment specification failed
```

### Steps to reproduce

The problem appears to be related to the following highlighted portion of my `configuration.nix`, since the infinite recursion disappears if I remove this option:

```diff
   nixpkgs = {
+    config = {
+      platform = pkgs.platforms.raspberrypi2;
+    };
     system = "armv7l-linux";
  };
```

It appears that at least one other user may have ran into this issue as well, according to https://github.com/NixOS/nixpkgs/issues/22014#issuecomment-285651855

@Ericson2314: do you think this problem may have been introduced with #22107?

## Technical details

* System: NixOS 17.03
* Nixpkgs version: 5e4b43df13ccb07ea2365dee5aefcd964945a16d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24170
