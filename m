From: "Keito Kajitani" <ijaketak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rictydiminished-with-firacode: fonttools requires python3
Date: Mon, 04 Nov 2019 06:18:28 +0000
Message-ID: <72762.patch.e153e962eebd@nixpkgs.nixlore.dev>
In-Reply-To: <72762@nixpkgs.nixlore.dev>
References: <72762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72762/commits/e153e962eebd439971664f58410c7895cd5d5171
X-GitHub-Login: ijaketak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/rictydiminished-with-firacode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/rictydiminished-with-firacode/default.nix b/pkgs/data/fonts/rictydiminished-with-firacode/default.nix
index 2e83d5b12d4c..e3275be5297c 100644
--- a/pkgs/data/fonts/rictydiminished-with-firacode/default.nix
+++ b/pkgs/data/fonts/rictydiminished-with-firacode/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, fontforge, pythonFull }:
+{ stdenv, fetchgit, fontforge, python3Full }:
 
 stdenv.mkDerivation rec {
   pname = "rictydiminished-with-firacode";
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     fontforge
-    (pythonFull.withPackages (ps: [
+    (python3Full.withPackages (ps: [
       ps.jinja2
       ps.py3to2
       ps.fonttools
