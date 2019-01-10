From: "Tyler Benster" <tbenst@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 18:21:44 +0000
Message-ID: <53769.patch.f622aac3467c@nixpkgs.nixlore.dev>
In-Reply-To: <53769@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769/commits/f622aac3467c18e07a5bebe0e128cb402fa0f181
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/bftools/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/biology/bftools/default.nix b/pkgs/applications/science/biology/bftools/default.nix
index aa30cbfc5ca7..473b76223f35 100644
--- a/pkgs/applications/science/biology/bftools/default.nix
+++ b/pkgs/applications/science/biology/bftools/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, makeWrapper, fetchurl, unzip, openjdk }:
+{ stdenv, lib, makeWrapper, fetchurl, unzip, jre }:
 
 stdenv.mkDerivation rec {
   name = "bftools-${version}";
@@ -11,13 +11,12 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp $(find ./* -maxdepth 1 ! -path "*.bat") $out/
+    cp $(find ./* -maxdepth 1 ! -path "*.bat") $out/bin
   '';
 
   postFixup = ''
-    for script in "$out"/bin/*; do
-      wrapProgram "$script" --prefix PATH : "${lib.makeBinPath [ openjdk ]}"
-    done
+    chmod +x $out/bin/bf.sh
+    wrapProgram $out/bin/bf.sh --prefix PATH : "${lib.makeBinPath [ jre ]}"
   '';
 
   buildInputs = [ unzip ];
