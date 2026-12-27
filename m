From: "Long Huynh Huu" <long@putputlaw.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eilmeldung: 1.10.1 -> 2.0.1
Date: Sun, 27 Dec 2026 19:27:51 +0000
Message-ID: <608181.patch.8167c6732e3b@nixpkgs.nixlore.dev>
In-Reply-To: <608181@nixpkgs.nixlore.dev>
References: <608181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608181/commits/8167c6732e3ba9c2e977fb92078f02158251cb9b
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eilmeldung/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ei/eilmeldung/package.nix b/pkgs/by-name/ei/eilmeldung/package.nix
index bfdf9a7b7ce4..5e831ece66a8 100644
--- a/pkgs/by-name/ei/eilmeldung/package.nix
+++ b/pkgs/by-name/ei/eilmeldung/package.nix
@@ -7,11 +7,12 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  tzdata,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "eilmeldung";
-  version = "1.10.1";
+  version = "2.0.1";
 
   __structuredAttrs = true;
 
@@ -19,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "christo-auer";
     repo = "eilmeldung";
     tag = finalAttrs.version;
-    hash = "sha256-JaRw4yFkePxqxD9kvW92dza0k4AVMTgXjORHHZufGyI=";
+    hash = "sha256-aKXa+KyOIV2/zwh5uJOPbF84vCukqWVNNUtDZ/MIKUY=";
   };
 
-  cargoHash = "sha256-0DRR92K40q0xVOQYOIrJ020hjmOJ5hkNY3Del62eInc=";
+  cargoHash = "sha256-cmh5mq0XfdNBiB6vUjHOlgZv0XCGCpVcPy6eI3w5ais=";
 
   buildInputs = [
     aws-lc
@@ -37,7 +38,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doInstallCheck = true;
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    tzdata
+  ];
 
   meta = {
     description = "Feature-rich TUI RSS reader based on the news-flash library";
