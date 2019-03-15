From: "Nick Novitski" <nick@expo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ngrok-2: remove unzip dependency from darwin build
Date: Fri, 15 Mar 2019 21:10:34 +0000
Message-ID: <57722.patch.1636c6ba5b11@nixpkgs.nixlore.dev>
In-Reply-To: <57722@nixpkgs.nixlore.dev>
References: <57722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57722/commits/1636c6ba5b1100d956108d87860d4c13828cee10
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ngrok-2/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/ngrok-2/default.nix b/pkgs/tools/networking/ngrok-2/default.nix
index 2a19cb52bb6f..12ccfac55fa8 100644
--- a/pkgs/tools/networking/ngrok-2/default.nix
+++ b/pkgs/tools/networking/ngrok-2/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, unzip }:
+{ stdenv, fetchurl }:
 
 with stdenv.lib;
 
@@ -13,14 +13,12 @@ stdenv.mkDerivation rec {
     url = "https://bin.equinox.io/a/iVLSfdAz1X4/ngrok-${version}-linux-amd64.tar.gz";
     sha256 = "1mn9iwgy6xzrjihikwc2k2j59igqmph0cwx17qp0ziap9lp5xxad";
   } else if stdenv.isDarwin then fetchurl {
-    url = "https://bin.equinox.io/a/dFaKVcgrvJ3/ngrok-${version}-darwin-386.zip";
-    sha256 = "0yfd250b55wcpgqd00rqfaa7a82f35fmybb31q5xwdbgc2i47pbh";
+    url = "https://bin.equinox.io/a/n1hZCd9dMfL/ngrok-${version}-darwin-386.tar.gz";
+    sha256 = "0rzy3m1zdnlm1mvz2q5lw359llspva7lr4fbzjwhxwznnszqpmh1";
   } else throw "platform ${stdenv.hostPlatform.system} not supported!";
 
   sourceRoot = ".";
 
-  nativeBuildInputs = optional stdenv.isDarwin unzip;
-
   installPhase = ''
     install -D ngrok $out/bin/ngrok
   '';
