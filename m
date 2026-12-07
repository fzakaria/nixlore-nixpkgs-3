From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/77] seedfiles: added passthru tests to verify tmpfiles generation behaviour
Date: Mon, 07 Dec 2026 12:52:17 +0000
Message-ID: <598753.patch.5a2361f585e3@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/5a2361f585e3b611ea298999ad632b44ce3757b9
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seedfiles/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seedfiles/package.nix b/pkgs/by-name/se/seedfiles/package.nix
index e8ee314cfbc9..fc568747c990 100644
--- a/pkgs/by-name/se/seedfiles/package.nix
+++ b/pkgs/by-name/se/seedfiles/package.nix
@@ -5,6 +5,7 @@
   libcap,
   meson,
   ninja,
+  nixosTests,
   nix-update-script,
   pkg-config,
   stdenv,
@@ -36,13 +37,21 @@ stdenv.mkDerivation (finalAttrs: {
     "-Ddefault_configs=disabled"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) tmpfiles;
+    };
+  };
 
   meta = {
     description = "Portable drop-in reimplementation of systemd-tmpfiles";
     homepage = "https://codeberg.org/Gardenhouse/seedfiles";
     mainProgram = "seedfiles";
-    maintainers = with lib.maintainers; [ es-sai-fi ];
+    maintainers = with lib.maintainers; [
+      es-sai-fi
+      guelakais
+    ];
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
   };
