From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fuse: re-add fusermount as an alias for fusermount3
Date: Wed, 30 Dec 2026 15:07:11 +0000
Message-ID: <609467.patch.8ed138f10a92@nixpkgs.nixlore.dev>
In-Reply-To: <609467@nixpkgs.nixlore.dev>
References: <609467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609467/commits/8ed138f10a9285c79b65a7c3a6474dbf420110ca
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids unnecessary breakage. If fuse refers to fuse3, fusermount should
refer to fusermount3.
---
 nixos/modules/programs/fuse.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/fuse.nix b/nixos/modules/programs/fuse.nix
index 14ea961179db..99376e6bf066 100644
--- a/nixos/modules/programs/fuse.nix
+++ b/nixos/modules/programs/fuse.nix
@@ -39,12 +39,19 @@ in
       pkgs.fuse3
     ];
 
-    security.wrappers.fusermount3 = {
-      group = "root";
-      owner = "root";
-      setuid = true;
-      source = "${lib.getBin pkgs.fuse3}/bin/fusermount3";
-    };
+    security.wrappers =
+      let
+        fusermount3 = {
+          setuid = true;
+          owner = "root";
+          group = "root";
+          source = "${lib.getBin pkgs.fuse3}/bin/fusermount3";
+        };
+      in
+      {
+        inherit fusermount3;
+        fusermount = fusermount3;
+      };
 
     environment.etc."fuse.conf".text = ''
       ${lib.optionalString (!cfg.userAllowOther) "#"}user_allow_other
