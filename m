From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] spandsp: don't propogate audiofile
Date: Thu, 07 May 2015 15:48:03 +0000
Message-ID: <7749.patch.f0b3a05e977d@nixpkgs.nixlore.dev>
In-Reply-To: <7749@nixpkgs.nixlore.dev>
References: <7749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7749/commits/f0b3a05e977df93b6b926d18b51fa2c6c204425c
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/spandsp/default.nix | 31 ++++++++++---------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/libraries/spandsp/default.nix b/pkgs/development/libraries/spandsp/default.nix
index 24dc443ca705..3d77d72eef7b 100644
--- a/pkgs/development/libraries/spandsp/default.nix
+++ b/pkgs/development/libraries/spandsp/default.nix
@@ -1,21 +1,22 @@
-{stdenv, fetchurl, audiofile, libtiff}:
+{ stdenv, fetchurl, audiofile, libtiff }:
+
 stdenv.mkDerivation rec {
-  version = "0.0.6";
-  name = "spandsp-${version}";
+  name = "spandsp-0.0.6";
+
   src=fetchurl {
-    url = "http://www.soft-switch.org/downloads/spandsp/spandsp-${version}.tar.gz";
+    url = "http://www.soft-switch.org/downloads/spandsp/${name}.tar.gz";
     sha256 = "0rclrkyspzk575v8fslzjpgp4y2s4x7xk3r55ycvpi4agv33l1fc";
   };
-  buildInputs = [];
-  propagatedBuildInputs = [audiofile libtiff];
-  meta = {
-    homepage = "http://www.creytiv.com/baresip.html";
-    platforms = with stdenv.lib.platforms; linux;
-    maintainers = with stdenv.lib.maintainers; [raskin];
-    license = with stdenv.lib.licenses; gpl2;
-    downloadPage = "http://www.soft-switch.org/downloads/spandsp/";
-    inherit version;
-    updateWalker = true;
+
+  buildInputs = [ audiofile ];
+
+  propagatedBuildInputs = [ libtiff ];
+
+  meta = with stdenv.lib; {
+    description = "SpanDSP is a library of DSP functions for telephony";
+    homepage = http://www.soft-switch.org/;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ raskin ];
+    license = licenses.gpl2;
   };
 }
-
