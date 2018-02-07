From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] theharvester: nitpicks
Date: Wed, 07 Feb 2018 17:30:03 +0000
Message-ID: <34704.patch.6985127bf0fe@nixpkgs.nixlore.dev>
In-Reply-To: <34704@nixpkgs.nixlore.dev>
References: <34704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34704/commits/6985127bf0fe2ea72c0b13e0dffc68249342196c
X-GitHub-Login: treemo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/theharvester/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/security/theharvester/default.nix b/pkgs/tools/security/theharvester/default.nix
index 754ce1171b64..6a340bdacd0f 100644
--- a/pkgs/tools/security/theharvester/default.nix
+++ b/pkgs/tools/security/theharvester/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, makeWrapper, python27Packages, fetchFromGitHub, python2 }:
+{ stdenv, makeWrapper, python2Packages, fetchFromGitHub, python2 }:
 
 stdenv.mkDerivation rec {
   pname = "theHarvester";
@@ -12,16 +12,14 @@ stdenv.mkDerivation rec {
     sha256 = "0gnm598y6paz0knwvdv1cx0w6ngdbbpzkdark3q5vs66yajv24w4";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+
   # add dependencies
-  propagatedBuildInputs = [
-    makeWrapper
-    python27Packages.requests
-  ];
+  propagatedBuildInputs = [ python2Packages.requests ];
 
   installPhase = ''
     # create dirs
-    mkdir -p $out/share/${pname}
-    mkdir -p $out/bin
+    mkdir -p $out/share/${pname} $out/bin
 
     # move project code
     mv * $out/share/${pname}/
@@ -29,11 +27,12 @@ stdenv.mkDerivation rec {
     # make project runnable
     chmod +x $out/share/${pname}/theHarvester.py
     cp -a $out/share/${pname}/theHarvester.py $out/bin
+
     wrapProgram "$out/bin/theHarvester.py" --prefix PYTHONPATH : $out/share/${pname}:$PYTHONPATH
   '';
 
   meta = with stdenv.lib; {
-    description = "E-mails, subdomains and names Harvester - OSINT";
+    description = "Gather E-mails, subdomains and names from different public sources";
     homepage = "https://github.com/laramies/theHarvester";
     platforms = platforms.all;
     maintainers = with maintainers; [ treemo ];
