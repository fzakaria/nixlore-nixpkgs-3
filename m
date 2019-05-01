From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lua*Packages.luuid: don't clear generated meta
Date: Wed, 01 May 2019 09:39:03 +0000
Message-ID: <60614.patch.bf3dea4164ed@nixpkgs.nixlore.dev>
In-Reply-To: <60614@nixpkgs.nixlore.dev>
References: <60614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60614/commits/bf3dea4164ed45848b23a680cb68bfcb747b080c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 0cf0c70faa10..43b7b877ece5 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -56,7 +56,7 @@ with super;
     '';
   });
 
-  luuid = super.luuid.override({
+  luuid = super.luuid.override(oa: {
     buildInputs = [ pkgs.libuuid ];
     extraConfig = ''
       variables = {
@@ -64,7 +64,7 @@ with super;
         LIBUUID_LIBDIR="${pkgs.lib.getLib pkgs.libuuid}/lib";
       }
     '';
-    meta = {
+    meta = oa.meta // {
       platforms = pkgs.lib.platforms.linux;
     };
   });
