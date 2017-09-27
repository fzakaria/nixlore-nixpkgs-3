From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xca: Remove unnecessary substituteInPlace
Date: Wed, 27 Sep 2017 01:02:46 +0000
Message-ID: <29827.patch.d9f84fd62078@nixpkgs.nixlore.dev>
In-Reply-To: <29827@nixpkgs.nixlore.dev>
References: <29827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29827/commits/d9f84fd620785e05b1e21ce859b429a03d547bcf
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine without.
---
 pkgs/applications/misc/xca/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/misc/xca/default.nix b/pkgs/applications/misc/xca/default.nix
index 80ecbdeba77f..2d2c2e2bff25 100644
--- a/pkgs/applications/misc/xca/default.nix
+++ b/pkgs/applications/misc/xca/default.nix
@@ -20,12 +20,6 @@ mkDerivation rec {
 
   configureFlags = [ "CXXFLAGS=-std=c++11" ];
 
-  preBuild = ''
-    substituteInPlace Local.mak \
-      --replace ${qtbase}/bin/moc ${qtbase.dev}/bin/moc \
-      --replace ${qtbase}/bin/uic ${qtbase.dev}/bin/uic
-  '';
-
   meta = with lib; {
     description = "Interface for managing asymetric keys like RSA or DSA";
     homepage = http://xca.sourceforge.net/;
