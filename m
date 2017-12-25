From: "Owen Lynch" <oclynch888@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pjsip: 2.6 -> 2.7.1
Date: Mon, 25 Dec 2017 17:30:20 +0000
Message-ID: <33055.patch.5c6925ba945c@nixpkgs.nixlore.dev>
In-Reply-To: <33055@nixpkgs.nixlore.dev>
References: <33055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33055/commits/5c6925ba945c160f2997dad9156f0def485be968
X-GitHub-Login: olynch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/pjsip/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
index bceabc2a64a9..79a7a4f0d318 100644
--- a/pkgs/applications/networking/pjsip/default.nix
+++ b/pkgs/applications/networking/pjsip/default.nix
@@ -2,15 +2,19 @@
 
 stdenv.mkDerivation rec {
   name = "pjsip-${version}";
-  version = "2.6";
+  version = "2.7.1";
 
   src = fetchurl {
     url = "http://www.pjsip.org/release/${version}/pjproject-${version}.tar.bz2";
-    sha256 = "1d67c58jn22f7h6smkykk5vwl3sqpc7xi2vm3j3lbn3lq6hisnig";
+    sha256 = "09ii5hgl5s7grx4fiimcl3s77i385h7b3kwpfa2q0arbl1ibryjr";
   };
 
   buildInputs = [ openssl libsamplerate alsaLib ];
 
+  preConfigure = ''
+    export LD=g++
+  '';
+
   postInstall = ''
     mkdir -p $out/bin
     cp pjsip-apps/bin/pjsua-* $out/bin/pjsua
@@ -25,7 +29,7 @@ stdenv.mkDerivation rec {
     description = "A multimedia communication library written in C, implementing standard based protocols such as SIP, SDP, RTP, STUN, TURN, and ICE";
     homepage = http://pjsip.org/;
     license = stdenv.lib.licenses.gpl2Plus;
-    maintainers = with stdenv.lib.maintainers; [viric];
+    maintainers = with stdenv.lib.maintainers; [viric olynch];
     platforms = with stdenv.lib.platforms; linux;
   };
 }
