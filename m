From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rocqPackages.rocqide: fix version strings
Date: Wed, 16 Dec 2026 08:11:24 +0000
Message-ID: <603099.patch.a68345204de4@nixpkgs.nixlore.dev>
In-Reply-To: <603099@nixpkgs.nixlore.dev>
References: <603099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603099/commits/a68345204de41b2cd155cffe096c5567500d82f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9793335e2cc4ffe3c576bf37ab6d40b8147918e3)
---
 pkgs/development/rocq-modules/rocqide/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocq-modules/rocqide/default.nix b/pkgs/development/rocq-modules/rocqide/default.nix
index cce313e96ab6..ea7a356a8895 100644
--- a/pkgs/development/rocq-modules/rocqide/default.nix
+++ b/pkgs/development/rocq-modules/rocqide/default.nix
@@ -30,8 +30,8 @@ mkRocqDerivation {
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
@@ -43,8 +43,8 @@ mkRocqDerivation {
   release = {
     "9.0.1".sha256 = rocqPackages_9_0.rocq-core.src.hash;
     "9.1.1".sha256 = rocqPackages_9_1.rocq-core.src.hash;
-    "9.2.0".sha256 = rocqPackages_9_2.rocq-core.src.hash;
-    "9.3.0".sha256 = rocqPackages_9_3.rocq-core.src.hash;
+    "9.2.1".sha256 = rocqPackages_9_2.rocq-core.src.hash;
+    "9.3.1".sha256 = rocqPackages_9_3.rocq-core.src.hash;
   };
 
   postPatch = ''
