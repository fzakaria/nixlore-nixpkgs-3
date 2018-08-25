From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] extract_url: use installFlags instead of patch
Date: Sat, 25 Aug 2018 13:27:54 +0000
Message-ID: <45624.patch.69dd4ac7fca2@nixpkgs.nixlore.dev>
In-Reply-To: <45624@nixpkgs.nixlore.dev>
References: <45624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45624/commits/69dd4ac7fca2e75d841107621085cf89142edbe4
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/extract_url/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/extract_url/default.nix b/pkgs/applications/misc/extract_url/default.nix
index 9746d890dc7c..c40cf3d2b9fe 100644
--- a/pkgs/applications/misc/extract_url/default.nix
+++ b/pkgs/applications/misc/extract_url/default.nix
@@ -25,10 +25,7 @@ in stdenv.mkDerivation rec {
   buildInputs = [ perl ] ++ perlDeps;
 
   makeFlags = "prefix=$(out)";
-
-  postPatch = ''
-    substituteInPlace Makefile --replace /usr/bin/install install
-  '';
+  installFlags = "INSTALL=install";
 
   postFixup = ''
     wrapProgram "$out/bin/extract_url" \
