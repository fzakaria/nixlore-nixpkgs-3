From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sqlite: add passthru.tests.pkg-config
Date: Wed, 16 Dec 2026 03:55:41 +0000
Message-ID: <603045.patch.e8e91839e3bd@nixpkgs.nixlore.dev>
In-Reply-To: <603045@nixpkgs.nixlore.dev>
References: <603045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603045/commits/e8e91839e3bd76d48e4cb872dcf492a710853560
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sqlite/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 662b6a6bc566..874a6d1330fe 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -14,6 +14,7 @@
   sqlite-analyzer,
   sqlite-rsync,
   tinysparql,
+  testers,
 
   # uses readline & ncurses for a better interactive experience if set to true
   interactive ? false,
@@ -203,6 +204,10 @@ stdenv.mkDerivation (finalAttrs: {
         sqlite-rsync
         tinysparql
         ;
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+        versionCheck = true;
+      };
     };
 
     updateScript = writeShellScript "update-sqlite" ''
