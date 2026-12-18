From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.cantarell-fonts: fix build
Date: Fri, 18 Dec 2026 04:24:20 +0000
Message-ID: <604059.patch.1514bbed1938@nixpkgs.nixlore.dev>
In-Reply-To: <604059@nixpkgs.nixlore.dev>
References: <604059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604059/commits/1514bbed1938cd79d192a7e9bb0f1d9c61e883ce
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cantarell-fonts/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/cantarell-fonts/package.nix b/pkgs/by-name/ca/cantarell-fonts/package.nix
index 7f76dde8a522..46c249855b0a 100644
--- a/pkgs/by-name/ca/cantarell-fonts/package.nix
+++ b/pkgs/by-name/ca/cantarell-fonts/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitLab,
   meson,
   ninja,
-  python3,
+  python3Packages,
   gettext,
   gitUpdater,
 }:
@@ -24,11 +24,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     meson
     ninja
-    python3.pkgs.afdko # for otfautohint
-    python3.pkgs.cffsubr
-    python3.pkgs.ufo2ft
-    python3.pkgs.ufolib2
-    python3.pkgs.uharfbuzz
+    python3Packages.afdko # for otfautohint
+    python3Packages.cffsubr
+    python3Packages.ufo2ft
+    python3Packages.ufolib2
+    python3Packages.uharfbuzz
     gettext
   ];
 
