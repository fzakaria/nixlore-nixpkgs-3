From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] nixos/zitadel: warn about the upgrade from 2.71
Date: Thu, 31 Dec 2026 20:53:49 +0000
Message-ID: <609953.patch.4096d1004ef8@nixpkgs.nixlore.dev>
In-Reply-To: <609953@nixpkgs.nixlore.dev>
References: <609953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609953/commits/4096d1004ef8b4921e4708dc877aae96eb247590
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231205349.FAIRqDFb1eQbwuOe-vHgItZpU6G8X3mV-_ugBmGGVl4@z>

Assisted-by: Claude Code (Claude Fable 5.2)
---
 nixos/modules/services/web-apps/zitadel.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/nixos/modules/services/web-apps/zitadel.nix b/nixos/modules/services/web-apps/zitadel.nix
index b68b215ef6bf..32cff8e1d6f3 100644
--- a/nixos/modules/services/web-apps/zitadel.nix
+++ b/nixos/modules/services/web-apps/zitadel.nix
@@ -1,5 +1,6 @@
 {
   config,
+  options,
   pkgs,
   lib,
   ...
@@ -277,6 +278,23 @@ in
       }
     ];
 
+    # NixOS releases before 27.05 shipped ZITADEL 2.71, so an installation
+    # from then may still have a database of that version.
+    warnings =
+      lib.optional
+        (
+          lib.versionOlder config.system.stateVersion "27.05"
+          && options.services.zitadel.package.highestPrio >= (lib.mkOptionDefault { }).priority
+        )
+        ''
+          ZITADEL was updated from 2.71 to 4.x. A database created by 2.71 is
+          migrated when the service starts, and the migration cannot be
+          undone. Upstream supports this upgrade only by way of 3.4.x, which
+          is not packaged; the package carries a patch for the direct
+          upgrade. Back up the database before starting the new version.
+          Set services.zitadel.package to suppress this warning.
+        '';
+
     # Since 4.0.0, new instances use Login V2 by default, which is a separate
     # application. Keep them on the Login V1 that is built into the zitadel
     # binary unless that application is enabled here. This only affects
