From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uptimed: No database
Date: Sun, 07 Jan 2018 11:31:21 +0000
Message-ID: <22437.c355815929@nixpkgs.nixlore.dev>
In-Reply-To: <22437@nixpkgs.nixlore.dev>
References: <22437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22437#issuecomment-355815929
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried yours and

```diff
diff --git a/nixos/modules/services/system/uptimed.nix b/nixos/modules/services/system/uptimed.nix
index b20d6096803..36dd5180760 100644
--- a/nixos/modules/services/system/uptimed.nix
+++ b/nixos/modules/services/system/uptimed.nix
@@ -42,6 +42,11 @@ in
         NoNewPrivileges         = "yes";
         ReadWriteDirectories    = stateDir;
         InaccessibleDirectories = "/home";
+        PermissionsStartOnly    = true;
+        ExecStartPre            = ''
+          ${coreutils}/bin/install --owner=uptimed -d ${stateDir}
+          ${coreutils}/bin/chown -R uptimed ${stateDir}
+        '';
         ExecStart               = "${pkgs.uptimed}/sbin/uptimed -f -p ${stateDir}/pid";
       };
 
```

but fails with:

```
error: while evaluating the attribute ‘config.system.build.toplevel’ at /home/m/dev/contrib/nixpkgs/nixos/modules/system/activation/top-level.nix:252:5:
while evaluating ‘foldr’ at /home/m/dev/contrib/nixpkgs/lib/lists.nix:34:20, called from /home/m/dev/contrib/nixpkgs/nixos/modules/system/activation/top-level.nix:132:12:
while evaluating ‘fold'’ at /home/m/dev/contrib/nixpkgs/lib/lists.nix:37:15, called from /home/m/dev/contrib/nixpkgs/lib/lists.nix:41:8:
while evaluating ‘showWarnings’ at /home/m/dev/contrib/nixpkgs/nixos/modules/system/activation/top-level.nix:98:18, called from /home/m/dev/contrib/nixpkgs/nixos/modules/system/activation/top-level.nix:105:16:
while evaluating ‘foldr’ at /home/m/dev/contrib/nixpkgs/lib/lists.nix:34:20, called from /home/m/dev/contrib/nixpkgs/nixos/modules/system/activation/top-level.nix:98:23:
while evaluating ‘fold'’ at /home/m/dev/contrib/nixpkgs/lib/lists.nix:37:15, called from /home/m/dev/contrib/nixpkgs/lib/lists.nix:41:8:
while evaluating the attribute ‘warnings’ at /home/m/dev/contrib/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/m/dev/contrib/nixpkgs/lib/modules.nix:75:45, called from /home/m/dev/contrib/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /home/m/dev/contrib/nixpkgs/lib/modules.nix:312:9:
while evaluating the option `warnings':
while evaluating the attribute ‘isDefined’ at /home/m/dev/contrib/nixpkgs/lib/modules.nix:344:5:
while evaluating ‘filterOverrides’ at /home/m/dev/contrib/nixpkgs/lib/modules.nix:419:21, called from /home/m/dev/contrib/nixpkgs/lib/modules.nix:328:18:
while evaluating ‘concatMap’ at /home/m/dev/contrib/nixpkgs/lib/lists.nix:102:18, called from /home/m/dev/contrib/nixpkgs/lib/modules.nix:425:8:
while evaluating ‘concatMap’ at /home/m/dev/contrib/nixpkgs/lib/lists.nix:102:18, called from /home/m/dev/contrib/nixpkgs/lib/modules.nix:323:17:
while evaluating anonymous function at /home/m/dev/contrib/nixpkgs/lib/modules.nix:323:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /home/m/dev/contrib/nixpkgs/lib/modules.nix:386:25, called from /home/m/dev/contrib/nixpkgs/lib/modules.nix:324:62:
while evaluating the attribute ‘value’ at /home/m/dev/contrib/nixpkgs/lib/modules.nix:216:48:
while evaluating the attribute ‘config.warnings’ at /home/m/dev/contrib/nixpkgs/nixos/modules/system/boot/systemd.nix:710:5:
while evaluating anonymous function at /home/m/dev/contrib/nixpkgs/lib/attrsets.nix:224:10, called from undefined position:
while evaluating anonymous function at /home/m/dev/contrib/nixpkgs/nixos/modules/system/boot/systemd.nix:710:51, called from /home/m/dev/contrib/nixpkgs/lib/attrsets.nix:224:16:
while evaluating ‘optional’ at /home/m/dev/contrib/nixpkgs/lib/lists.nix:198:20, called from /home/m/dev/contrib/nixpkgs/nixos/modules/system/boot/systemd.nix:711:7:
while evaluating the attribute ‘serviceConfig.Type’ at /home/m/dev/contrib/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/m/dev/contrib/nixpkgs/lib/modules.nix:75:45, called from /home/m/dev/contrib/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute ‘value’ at /home/m/dev/contrib/nixpkgs/lib/modules.nix:312:9:
while evaluating the option `systemd.services.uptimed.serviceConfig':
while evaluating the attribute ‘mergedValue’ at /home/m/dev/contrib/nixpkgs/lib/modules.nix:339:5:
while evaluating anonymous function at /home/m/dev/contrib/nixpkgs/lib/modules.nix:339:32, called from /home/m/dev/contrib/nixpkgs/lib/modules.nix:339:19:
while evaluating ‘merge’ at /home/m/dev/contrib/nixpkgs/lib/types.nix:263:20, called from /home/m/dev/contrib/nixpkgs/lib/modules.nix:342:8:
while evaluating ‘mapAttrs’ at /home/m/dev/contrib/nixpkgs/lib/attrsets.nix:198:17, called from /home/m/dev/contrib/nixpkgs/lib/types.nix:264:9:
while evaluating ‘filterAttrs’ at /home/m/dev/contrib/nixpkgs/lib/attrsets.nix:115:23, called from /home/m/dev/contrib/nixpkgs/lib/types.nix:264:35:
while evaluating ‘concatMap’ at /home/m/dev/contrib/nixpkgs/lib/lists.nix:102:18, called from /home/m/dev/contrib/nixpkgs/lib/attrsets.nix:116:18:
while evaluating anonymous function at /home/m/dev/contrib/nixpkgs/lib/attrsets.nix:116:29, called from undefined position:
while evaluating anonymous function at /home/m/dev/contrib/nixpkgs/lib/types.nix:264:51, called from /home/m/dev/contrib/nixpkgs/lib/attrsets.nix:116:62:
while evaluating the attribute ‘ExecStartPre’ at /home/m/dev/contrib/nixpkgs/lib/attrsets.nix:334:7:
while evaluating anonymous function at /home/m/dev/contrib/nixpkgs/lib/types.nix:264:86, called from /home/m/dev/contrib/nixpkgs/lib/attrsets.nix:334:15:
while evaluating the attribute ‘optionalValue’ at /home/m/dev/contrib/nixpkgs/lib/modules.nix:346:5:
while evaluating ‘filterOverrides’ at /home/m/dev/contrib/nixpkgs/lib/modules.nix:419:21, called from /home/m/dev/contrib/nixpkgs/lib/modules.nix:328:18:
while evaluating ‘concatMap’ at /home/m/dev/contrib/nixpkgs/lib/lists.nix:102:18, called from /home/m/dev/contrib/nixpkgs/lib/modules.nix:425:8:
while evaluating ‘concatMap’ at /home/m/dev/contrib/nixpkgs/lib/lists.nix:102:18, called from /home/m/dev/contrib/nixpkgs/lib/modules.nix:323:17:
while evaluating anonymous function at /home/m/dev/contrib/nixpkgs/lib/modules.nix:323:28, called from undefined position:
while evaluating ‘dischargeProperties’ at /home/m/dev/contrib/nixpkgs/lib/modules.nix:386:25, called from /home/m/dev/contrib/nixpkgs/lib/modules.nix:324:62:
while evaluating the attribute ‘value’ at /home/m/dev/contrib/nixpkgs/lib/types.nix:269:55:
while evaluating the attribute ‘ExecStartPre’ at /home/m/dev/contrib/nixpkgs/nixos/modules/services/system/uptimed.nix:46:9:
undefined variable ‘coreutils’ at /home/m/dev/contrib/nixpkgs/nixos/modules/services/system/uptimed.nix:47:13
```

tested on

* System: 18.03pre124015.f59a0f7f1a6 (Impala)
* Nix version: nix-env (Nix) 1.11.16
* Nixpkgs version: "18.03pre124015.f59a0f7f1a6"
* Sandboxing enabled: build-use-sandbox = true

(diff applied on f59a0f7f1a6)
