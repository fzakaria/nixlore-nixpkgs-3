From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rocqPackages.rocqide-server: fix version strings
Date: Tue, 15 Dec 2026 10:24:42 +0000
Message-ID: <602717.patch.26db2dcea7f4@nixpkgs.nixlore.dev>
In-Reply-To: <602717@nixpkgs.nixlore.dev>
References: <602717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602717/commits/26db2dcea7f442715370a7100ca6ed86c942bc96
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215102442.u8N5kmXbip41SknSb3s4ysFJrpeGiNSk6-_vzRu3PCA@z>

---
 pkgs/development/rocq-modules/rocqide-server/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocq-modules/rocqide-server/default.nix b/pkgs/development/rocq-modules/rocqide-server/default.nix
index 2c25ba4b6045..73655fb11cb4 100644
--- a/pkgs/development/rocq-modules/rocqide-server/default.nix
+++ b/pkgs/development/rocq-modules/rocqide-server/default.nix
@@ -38,8 +38,8 @@ mkRocqDerivation rec {
     in
     with lib.versions;
     lib.switch rocq-core.version [
-      (case (isEq "9.3") "9.3.0")
-      (case (isEq "9.2") "9.2.0")
+      (case (isEq "9.3") "9.3.1")
+      (case (isEq "9.2") "9.2.1")
       (case (isEq "9.1") "9.1.1")
       (case (isEq "9.0") "9.0.1")
     ] null;
@@ -51,8 +51,8 @@ mkRocqDerivation rec {
   release = {
     "9.0.1".sha256 = rocqPackages_9_0.rocq-core.src.hash;
     "9.1.1".sha256 = rocqPackages_9_1.rocq-core.src.hash;
-    "9.2.0".sha256 = rocqPackages_9_2.rocq-core.src.hash;
-    "9.3.0".sha256 = rocqPackages_9_3.rocq-core.src.hash;
+    "9.2.1".sha256 = rocqPackages_9_2.rocq-core.src.hash;
+    "9.3.1".sha256 = rocqPackages_9_3.rocq-core.src.hash;
   };
 
   postPatch = ''
