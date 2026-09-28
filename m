From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] microsoft-edge: specify meta.cpeParts
Date: Mon, 28 Sep 2026 22:13:34 +0000
Message-ID: <568040.patch.9979a7daeb04@nixpkgs.nixlore.dev>
In-Reply-To: <568040@nixpkgs.nixlore.dev>
References: <568040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568040/commits/9979a7daeb04f493fcfcc82608081524eb0a96cd
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microsoft-edge/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 14d345c21515..3c2981d857db 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -185,7 +185,8 @@ let
   ];
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
-    inherit pname meta;
+    inherit pname;
+    meta = meta // mkCpeParts finalAttrs.version;
     version = "159.0.4402.72";
 
     src = fetchurl {
@@ -295,7 +296,8 @@ let
   });
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
-    inherit pname meta;
+    inherit pname;
+    meta = meta // mkCpeParts finalAttrs.version;
     version = "159.0.4402.72";
     uuid = "4a9e0f88-49ce-4355-8c11-c6c0d56cc807";
 
@@ -360,6 +362,14 @@ let
     mainProgram = "microsoft-edge-stable";
   };
 
+  mkCpeParts = version: {
+    identifiers.cpeParts = {
+      vendor = "microsoft";
+      product = "edge_chromium";
+      inherit version;
+      update = "*";
+    };
+  };
 in
 if stdenvNoCC.hostPlatform.isDarwin then
   darwin
