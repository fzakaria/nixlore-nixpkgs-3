From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] use recursive attribute set
Date: Wed, 18 Apr 2018 10:19:38 +0000
Message-ID: <39106.patch.5a3a794875e7@nixpkgs.nixlore.dev>
In-Reply-To: <39106@nixpkgs.nixlore.dev>
References: <39106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39106/commits/5a3a794875e7de0a4a0481b03c203b64ba0b1c22
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/audio/vamp/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/audio/vamp/default.nix b/pkgs/development/libraries/audio/vamp/default.nix
index f8b1006d2eb7..593cc4094f23 100644
--- a/pkgs/development/libraries/audio/vamp/default.nix
+++ b/pkgs/development/libraries/audio/vamp/default.nix
@@ -1,31 +1,30 @@
 # set VAMP_PATH ?
-# plugins availible on sourceforge and http://www.vamp-plugins.org/download.html (various licenses)
+# plugins available on sourceforge and http://www.vamp-plugins.org/download.html (various licenses)
 
 { stdenv, fetchFromGitHub, pkgconfig, libsndfile }:
 
 rec {
 
-  vampSDK = stdenv.mkDerivation {
-    name = "vamp-sdk-2.7.1";
-    # version = "2.7.1";
+  vampSDK = stdenv.mkDerivation rec {
+    name = "vamp-sdk-${version}";
 
     src = fetchFromGitHub {
       owner = "c4dm";
       repo = "vamp-plugin-sdk";
-      rev = "vamp-plugin-sdk-v2.7.1";
+      rev = "vamp-plugin-sdk-v${version}";
       sha256 = "1ifd6l6b89pg83ss4gld5i72fr0cczjnl2by44z5jnndsg3sklw4";
     };
 
-  nativeBuildInputs = [ pkgconfig ];
+    nativeBuildInputs = [ pkgconfig ];
+
     buildInputs = [ libsndfile ];
 
     meta = with stdenv.lib; {
       description = "Audio processing plugin system for plugins that extract descriptive information from audio data";
       homepage = https://sourceforge.net/projects/vamp;
       license = licenses.bsd3;
-      maintainers = [ maintainers.goibhniu maintainers.marcweber ];
+      maintainers = with maintainers; [ goibhniu marcweber ];
       platforms = platforms.linux;
     };
   };
-
 }
