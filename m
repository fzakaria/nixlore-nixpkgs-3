From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] djv: 3.8.0 -> 3.8.1
Date: Tue, 29 Dec 2026 18:25:00 +0000
Message-ID: <609049.patch.afac8854d10a@nixpkgs.nixlore.dev>
In-Reply-To: <609049@nixpkgs.nixlore.dev>
References: <609049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609049/commits/afac8854d10abd35b2a04437bf8360a899196c8f
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djv/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dj/djv/package.nix b/pkgs/by-name/dj/djv/package.nix
index 873afcd6c1db..fde61c19e45d 100644
--- a/pkgs/by-name/dj/djv/package.nix
+++ b/pkgs/by-name/dj/djv/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "djv";
-  version = "3.8.0";
+  version = "3.8.1";
 
   src = fetchFromGitHub {
     owner = "grizzlypeak3d";
     repo = "djv";
     tag = finalAttrs.version;
-    hash = "sha256-7yzt+d361SQhhgFdLs+G3xeeKlqA4HNAi3k0g0vuhBY=";
+    hash = "sha256-hmOpnsGa9A5xwViQPNwSZtWeVOLNCjB6tBHsg0rL42Q=";
   };
 
   postPatch = ''
@@ -78,7 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Professional review software for VFX, animation, and film production";
-    homepage = "https://darbyjohnston.github.io/DJV/";
+    homepage = "https://grizzlypeak3d.com/";
+    changelog = "${finalAttrs.src.meta.homepage}/blob/${finalAttrs.src.tag}/ChangeLog.md";
     platforms = with lib.platforms; linux ++ darwin;
     maintainers = with lib.maintainers; [
       blitz
