From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_pythonPackages.mutagen:_1.36_=E2=86=92_1.40.0?=
Date: Fri, 30 Mar 2018 13:06:29 +0000
Message-ID: <38122.patch.53fc399bbb44@nixpkgs.nixlore.dev>
In-Reply-To: <38122@nixpkgs.nixlore.dev>
References: <38122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38122/commits/53fc399bbb44d39f0b436e0fda419a9f4fb5b828
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mutagen/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mutagen/default.nix b/pkgs/development/python-modules/mutagen/default.nix
index 5190c247f778..46658520cb58 100644
--- a/pkgs/development/python-modules/mutagen/default.nix
+++ b/pkgs/development/python-modules/mutagen/default.nix
@@ -1,28 +1,31 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, hypothesis
+, pycodestyle
+, pyflakes
 , pytest
 , pkgs
 }:
 
 buildPythonPackage rec {
   pname = "mutagen";
-  version = "1.36";
+  version = "1.40.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1kabb9b81hgvpd3wcznww549vss12b1xlvpnxg1r6n4c7gikgvnp";
+    sha256 = "0ppfmpf60c78p4yp7in3f8y1l1fd34a38vw9swpg2fl6hz7c58mj";
   };
 
   checkInputs = [
     pkgs.faad2 pkgs.flac pkgs.vorbis-tools pkgs.liboggz
-    pkgs.glibcLocales pytest
+    pkgs.glibcLocales pycodestyle pyflakes pytest hypothesis
   ];
   LC_ALL = "en_US.UTF-8";
 
   meta = with lib; {
     description = "Python multimedia tagging library";
     homepage = https://mutagen.readthedocs.io/;
-    license = licenses.lgpl2;
+    license = licenses.lgpl2Plus;
   };
 }
