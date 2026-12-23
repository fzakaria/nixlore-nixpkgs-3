From: "Fabian Rigoll" <88741530+FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsearch: 0.2.3 -> 0.3.3
Date: Wed, 23 Dec 2026 21:25:41 +0000
Message-ID: <606646.patch.29bca98d8c57@nixpkgs.nixlore.dev>
In-Reply-To: <606646@nixpkgs.nixlore.dev>
References: <606646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606646/commits/29bca98d8c5758d60d07d7899d302ac047fc3740
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cboxdoerfer/fsearch/blob/0.3.3/NEWS
Include itstool (necessary for yelp help). Without it the update bot isn't able
to update the package.
Enable upstream tests.
Change rev to tag.

Assisted-by: Claude Code:claude-opus-5-5
---
 pkgs/by-name/fs/fsearch/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fs/fsearch/package.nix b/pkgs/by-name/fs/fsearch/package.nix
index bfe096c17c00..12ab63a41b3e 100644
--- a/pkgs/by-name/fs/fsearch/package.nix
+++ b/pkgs/by-name/fs/fsearch/package.nix
@@ -12,17 +12,18 @@
   wrapGAppsHook3,
   gettext,
   icu,
+  itstool,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fsearch";
-  version = "0.2.3";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "cboxdoerfer";
     repo = "fsearch";
-    rev = finalAttrs.version;
-    hash = "sha256-VBcoDxh4ip2zLBcXVHDe9s1lVRQF4bZJKsGUt6sPcos=";
+    tag = finalAttrs.version;
+    hash = "sha256-6rHreuXFw7YNiO9e6A5R5dfXoxag0XQfRgYPk5KBMpI=";
   };
 
   nativeBuildInputs = [
@@ -32,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     wrapGAppsHook3
     gettext
+    itstool
   ];
 
   buildInputs = [
@@ -41,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
     icu
   ];
 
+  doCheck = true;
+
   meta = {
     description = "Fast file search utility for Unix-like systems based on GTK+3";
     homepage = "https://github.com/cboxdoerfer/fsearch.git";
