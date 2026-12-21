From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] telegraph: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:51:00 +0000
Message-ID: <605549.patch.dabb88d3da6b@nixpkgs.nixlore.dev>
In-Reply-To: <605549@nixpkgs.nixlore.dev>
References: <605549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605549/commits/dabb88d3da6bb8f263c9fe46e491d36fe1350aea
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/te/telegraph/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/te/telegraph/package.nix b/pkgs/by-name/te/telegraph/package.nix
index da808a909cc2..ac6046a6c420 100644
--- a/pkgs/by-name/te/telegraph/package.nix
+++ b/pkgs/by-name/te/telegraph/package.nix
@@ -13,6 +13,13 @@
   wrapGAppsHook4,
 }:
 
+let
+  pythonEnv = python3.withPackages (
+    ps: with ps; [
+      pygobject3
+    ]
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegraph";
   version = "0.1.8";
@@ -24,23 +31,23 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-m36YHIo1PaDunnC12feSAbwwG1+E7s90fzOKskHtIag=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     desktop-file-utils
     gobject-introspection
     meson
     ninja
     pkg-config
+    pythonEnv # Shebang of telegraph from python.find_installation
     wrapGAppsHook4
   ];
 
   buildInputs = [
     gtk4
     libadwaita
-    (python3.withPackages (
-      ps: with ps; [
-        pygobject3
-      ]
-    ))
+    pythonEnv
   ];
 
   meta = {
