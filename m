From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] globalplatform: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:57:17 +0000
Message-ID: <605554.patch.758ead87bf60@nixpkgs.nixlore.dev>
In-Reply-To: <605554@nixpkgs.nixlore.dev>
References: <605554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605554/commits/758ead87bf607afabdf5a47d4352240e0688fa6d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/gl/globalplatform/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/globalplatform/package.nix b/pkgs/by-name/gl/globalplatform/package.nix
index b78a9e58c043..e541f8e95d7b 100644
--- a/pkgs/by-name/gl/globalplatform/package.nix
+++ b/pkgs/by-name/gl/globalplatform/package.nix
@@ -11,6 +11,7 @@
   graphviz,
   openssl,
   cmocka,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-ZnPu94q4wye9uH8A7N13Q5kt9M5sJjTEHpeveVUpLzc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     cmake
@@ -33,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of the gpshell3 example scripts
     zlib
     openssl
   ]
@@ -46,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  nativeCheckInputs = [
+  checkInputs = [
     cmocka
   ];
 
