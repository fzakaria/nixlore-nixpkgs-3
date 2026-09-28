From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] google-chrome: specify meta.cpeParts
Date: Mon, 28 Sep 2026 22:13:33 +0000
Message-ID: <568040.patch.4a8f6b021117@nixpkgs.nixlore.dev>
In-Reply-To: <568040@nixpkgs.nixlore.dev>
References: <568040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568040/commits/4a8f6b021117553ccc91160f255a5c9d34855be7
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-chrome/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 29082aeeedde..0074a44ff0cf 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -180,7 +180,8 @@ let
   ];
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
-    inherit pname meta;
+    inherit pname;
+    meta = meta // mkCpeParts finalAttrs.version;
     version = "159.0.8154.112";
 
     src =
@@ -309,7 +310,8 @@ let
   });
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
-    inherit pname meta;
+    inherit pname;
+    meta = meta // mkCpeParts finalAttrs.version;
     version = "159.0.8154.113";
 
     src = fetchurl {
@@ -370,6 +372,15 @@ let
     mainProgram = "google-chrome-stable";
     mainDarwinApp = "Google Chrome.app";
   };
+
+  mkCpeParts = version: {
+    identifiers.cpeParts = {
+      vendor = "google";
+      product = "chrome";
+      update = "*";
+      inherit version;
+    };
+  };
 in
 if stdenvNoCC.hostPlatform.isDarwin then
   darwin
