From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] framework-settings: add LRFLEW and nolith as maintainers
Date: Tue, 29 Dec 2026 09:29:48 +0000
Message-ID: <608854.patch.bd293c8e7b76@nixpkgs.nixlore.dev>
In-Reply-To: <608854@nixpkgs.nixlore.dev>
References: <608854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608854/commits/bd293c8e7b762e0604622b195194f53e33c74f87
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2d43f0cf43fc006efc1e296bfd01dbd06c036129)
---
 nixos/modules/programs/framework-settings.nix     | 5 +++++
 pkgs/by-name/fr/framework-settings/frameworkd.nix | 4 ++++
 pkgs/by-name/fr/framework-settings/package.nix    | 4 ++++
 3 files changed, 13 insertions(+)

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
