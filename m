From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mkchromecast: use python3Packages instead of individual derivations
Date: Wed, 10 Apr 2019 21:31:37 +0000
Message-ID: <59280.patch.3d263851b0ff@nixpkgs.nixlore.dev>
In-Reply-To: <59280@nixpkgs.nixlore.dev>
References: <59280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59280/commits/3d263851b0ff1c3c9439e93cb03a07ebdf452faf
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mkchromecast/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix                 | 4 +---
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/mkchromecast/default.nix b/pkgs/applications/misc/mkchromecast/default.nix
index 8c743c29565e..5462abde3eaa 100644
--- a/pkgs/applications/misc/mkchromecast/default.nix
+++ b/pkgs/applications/misc/mkchromecast/default.nix
@@ -1,7 +1,6 @@
-{ lib, fetchFromGitHub, buildPythonApplication, pulseaudio
-, PyChromecast, psutil, mutagen, flask, pyqt5, netifaces, requests, soco
+{ lib, fetchFromGitHub, pulseaudio, python3Packages
 , vorbis-tools, sox, lame, flac, faac, ffmpeg }:
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "mkchromecast";
   version = "unstable-2019-04-07";
   src = fetchFromGitHub {
@@ -11,8 +10,9 @@ buildPythonApplication rec {
     sha256 = "05ldgx583s4b3qqn2r3sj7wjmfdqndkm59g2bwdkpz7pbcahkfmr";
   };
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python3Packages; [
     PyChromecast psutil mutagen flask pyqt5 netifaces requests soco
+  ] ++ [
     pulseaudio vorbis-tools sox lame flac faac ffmpeg
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4becbae4a3bd..a834e85f2fa0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21930,9 +21930,7 @@ in
 
   m4rie = callPackage ../development/libraries/science/math/m4rie { };
 
-  mkchromecast = callPackage ../applications/misc/mkchromecast {
-    inherit (python3Packages) buildPythonApplication PyChromecast psutil mutagen flask pyqt5 netifaces requests soco;
-  };
+  mkchromecast = callPackage ../applications/misc/mkchromecast { };
 
   mkl = callPackage ../development/libraries/science/math/mkl { };
 
