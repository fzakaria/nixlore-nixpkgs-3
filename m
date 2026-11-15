From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-settings: add LRFLEW and nolith as maintainers
Date: Sun, 15 Nov 2026 03:14:50 +0000
Message-ID: <588455.patch.35a3a7da5821@nixpkgs.nixlore.dev>
In-Reply-To: <588455@nixpkgs.nixlore.dev>
References: <588455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588455/commits/35a3a7da582144eb0a3c84293064ea71738b26d2
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   | 6 ++++++
 nixos/modules/programs/framework-settings.nix     | 2 ++
 pkgs/by-name/fr/framework-settings/frameworkd.nix | 1 +
 pkgs/by-name/fr/framework-settings/package.nix    | 1 +
 4 files changed, 10 insertions(+)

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
index 15f6714ba79b..d3e0449b7bf5 100644
--- a/nixos/modules/programs/framework-settings.nix
+++ b/nixos/modules/programs/framework-settings.nix
@@ -21,4 +21,6 @@ in
     # Reapply write-only hardware settings after reboot.
     systemd.services.frameworkd.wantedBy = [ "multi-user.target" ];
   };
+
+  meta.maintainers = with lib.maintainers; [ LRFLEW nolith ];
 }
diff --git a/pkgs/by-name/fr/framework-settings/frameworkd.nix b/pkgs/by-name/fr/framework-settings/frameworkd.nix
index 90b6ea0e7417..d618b885527d 100644
--- a/pkgs/by-name/fr/framework-settings/frameworkd.nix
+++ b/pkgs/by-name/fr/framework-settings/frameworkd.nix
@@ -30,6 +30,7 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/flamingspaz/framework-settings";
     license = lib.licenses.gpl3Plus;
     mainProgram = "frameworkd";
+    maintainers = with lib.maintainers; [ LRFLEW nolith ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/fr/framework-settings/package.nix b/pkgs/by-name/fr/framework-settings/package.nix
index 07750757a26d..925e7817c431 100644
--- a/pkgs/by-name/fr/framework-settings/package.nix
+++ b/pkgs/by-name/fr/framework-settings/package.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Framework Laptop settings GUI, KDE module, and system service";
     homepage = "https://github.com/flamingspaz/framework-settings";
     license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ LRFLEW nolith ];
     platforms = lib.platforms.linux;
   }
   // lib.optionalAttrs withGui {
