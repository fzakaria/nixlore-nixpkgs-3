From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abcmidi: 2017.11.27 -> 2017.12.10
Date: Wed, 13 Dec 2017 19:09:07 +0000
Message-ID: <32639.patch.a93a86ac8341@nixpkgs.nixlore.dev>
In-Reply-To: <32639@nixpkgs.nixlore.dev>
References: <32639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32639/commits/a93a86ac834140ce0f3194d2061b80a5489d2437
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/abcmidi/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/audio/abcmidi/default.nix b/pkgs/tools/audio/abcmidi/default.nix
index dee7d19e8c7b..49647aafc11b 100644
--- a/pkgs/tools/audio/abcmidi/default.nix
+++ b/pkgs/tools/audio/abcmidi/default.nix
@@ -1,17 +1,15 @@
-{ stdenv, fetchurl, unzip }:
+{ stdenv, fetchzip }:
 
 stdenv.mkDerivation rec {
   name = "abcMIDI-${version}";
-  version = "2017.11.27";
+  version = "2017.12.10";
 
   # You can find new releases on http://ifdo.ca/~seymour/runabc/top.html
-  src = fetchurl {
+  src = fetchzip {
     url = "http://ifdo.ca/~seymour/runabc/${name}.zip";
-    sha256 = "095nnyaqnsr3v7hsswpad9g0hxdnr4s6z8yk1bmr3g1j0cfv1xs9";
+    sha256 = "0m6mv6hlpzg14y5vsjicvi6lpmymsi1q4wz8sfliric3n1zb7ygz";
   };
 
-  nativeBuildInputs = [ unzip ];
-
   # There is also a file called "makefile" which seems to be preferred by the standard build phase
   makefile = "Makefile";
 
