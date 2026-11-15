From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-settings: add LRFLEW and nolith as maintainers
Date: Sun, 15 Nov 2026 03:14:50 +0000
Message-ID: <588455.patch.4e868e19be7d@nixpkgs.nixlore.dev>
In-Reply-To: <588455@nixpkgs.nixlore.dev>
References: <588455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588455/commits/4e868e19be7d61b4519539b7b50bd0a2ddf27235
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   | 6 ++++++
 nixos/modules/programs/framework-settings.nix     | 5 +++++
 pkgs/by-name/fr/framework-settings/frameworkd.nix | 4 ++++
 pkgs/by-name/fr/framework-settings/package.nix    | 4 ++++
 4 files changed, 19 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6f3ac3bb8bf2..1949c28c425d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17649,6 +17649,12 @@
     githubId = 639066;
     name = "Luke Rewega";
   };
+  LRFLEW = {
+    name = "LRFLEW";
+    github = "LRFLEW";
+    githubId = 607715;
+    email = "nixpkgs@lrflew.com";
+  };
   lriesebos = {
     name = "Leon Riesebos";
     github = "lriesebos";
diff --git a/nixos/modules/programs/framework-settings.nix b/nixos/modules/programs/framework-settings.nix
index 15f6714ba79b..f5c38a148337 100644
--- a/nixos/modules/programs/framework-settings.nix
+++ b/nixos/modules/programs/framework-settings.nix
@@ -21,4 +21,9 @@ in
     # Reapply write-only hardware settings after reboot.
     systemd.services.frameworkd.wantedBy = [ "multi-user.target" ];
   };
+
+  meta.maintainers = with lib.maintainers; [
+    LRFLEW
+    nolith
+  ];
 }
diff --git a/pkgs/by-name/fr/framework-settings/frameworkd.nix b/pkgs/by-name/fr/framework-settings/frameworkd.nix
index 90b6ea0e7417..4585ac6e5755 100644
--- a/pkgs/by-name/fr/framework-settings/frameworkd.nix
+++ b/pkgs/by-name/fr/framework-settings/frameworkd.nix
@@ -31,5 +31,9 @@ rustPlatform.buildRustPackage {
     license = lib.licenses.gpl3Plus;
     mainProgram = "frameworkd";
     platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      LRFLEW
+      nolith
+    ];
   };
 }
diff --git a/pkgs/by-name/fr/framework-settings/package.nix b/pkgs/by-name/fr/framework-settings/package.nix
index 07750757a26d..5549ba891d41 100644
--- a/pkgs/by-name/fr/framework-settings/package.nix
+++ b/pkgs/by-name/fr/framework-settings/package.nix
@@ -82,6 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/flamingspaz/framework-settings";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      LRFLEW
+      nolith
+    ];
   }
   // lib.optionalAttrs withGui {
     mainProgram = "framework-settings";
