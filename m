From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] why3find: 1.3.1 -> 1.4.0
Date: Thu, 17 Dec 2026 11:06:09 +0000
Message-ID: <603639.patch.5179cfe8c490@nixpkgs.nixlore.dev>
In-Reply-To: <603639@nixpkgs.nixlore.dev>
References: <603639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603639/commits/5179cfe8c490a8b221e4a2b6308c583eb465f235
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/why3find/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wh/why3find/package.nix b/pkgs/by-name/wh/why3find/package.nix
index d2b40a43888c..ad31636a3689 100644
--- a/pkgs/by-name/wh/why3find/package.nix
+++ b/pkgs/by-name/wh/why3find/package.nix
@@ -8,9 +8,15 @@
   why3,
 }:
 
+let
+  why3_1_9_0 = why3.override {
+    version = "1.9.0";
+  };
+
+in
 ocamlPackages.buildDunePackage (finalAttrs: {
   pname = "why3find";
-  version = "1.3.1";
+  version = "1.4.0";
 
   # why3find looks up its dune-site locations in its library directory at
   # runtime, so the library can't be split into a separate "dev" output.
@@ -21,7 +27,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
     owner = "pub";
     repo = "why3find";
     tag = finalAttrs.version;
-    hash = "sha256-vDqGp8sznG+QC4T0JpvkGvBY7eIlgfwQTKq/pnGLjDA=";
+    hash = "sha256-eumB7M0F4CAVVYtvabjsJzWKEGtpouzMOm70i2C0Wj4=";
   };
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
@@ -35,7 +41,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
   propagatedBuildInputs = with ocamlPackages; [
     dune-site
     terminal_size
-    why3
+    why3_1_9_0
     yojson
     xdg
   ];
@@ -44,7 +50,7 @@ ocamlPackages.buildDunePackage (finalAttrs: {
 
   nativeCheckInputs = [
     alt-ergo.bin
-    why3
+    why3_1_9_0
   ];
 
   checkInputs = with ocamlPackages; [
