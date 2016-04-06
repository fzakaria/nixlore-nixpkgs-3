From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add option to restrict process information to process owners
Date: Wed, 06 Apr 2016 02:42:40 +0000
Message-ID: <14372.c206089801@nixpkgs.nixlore.dev>
In-Reply-To: <14372@nixpkgs.nixlore.dev>
References: <14372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14372#issuecomment-206089801
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this. With this patch, it works in a container _but_ doesn't switch configuration properly. This is because we need to fix `switch-to-configuration.pl` so that it would restart `systemd-remount-fs.service` when `/proc` or `/sys` are touched (this looks like a bug).

```
diff --git a/nixos/modules/security/hidepid.nix b/nixos/modules/security/hidepid.nix
index 0e8bf1c..1795878 100644
--- a/nixos/modules/security/hidepid.nix
+++ b/nixos/modules/security/hidepid.nix
@@ -33,9 +33,13 @@ in
     # Note: these options must be set regardless of whether the module is
     # "enabled" to ensure that the effect of enabling process information hiding
     # is undone when the module is disabled.
-    fileSystems."/proc".options = [
-      ''hidepid=${if cfg.enable then "2" else "0"}''
-      ''gid=${if (cfg.enable && cfg.procGID != null) then "${toString cfg.procGID}" else "0"}''
-    ];
+    fileSystems."/proc" = {
+      device = "proc";
+      fsType = "proc";
+      options = [
+        ''hidepid=${if cfg.enable then "2" else "0"}''
+        ''gid=${if (cfg.enable && cfg.procGID != null) then "${toString cfg.procGID}" else "0"}''
+      ];
+    };
   };
 }
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index a3c8352..4505ad7 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -783,7 +783,6 @@ in
     systemd.services.systemd-binfmt.wants = [ "proc-sys-fs-binfmt_misc.automount" ];

     # Don't bother with certain units in containers.
-    systemd.services.systemd-remount-fs.unitConfig.ConditionVirtualization = "!container";
     systemd.services.systemd-random-seed.unitConfig.ConditionVirtualization = "!container";

   };
(END)
```
