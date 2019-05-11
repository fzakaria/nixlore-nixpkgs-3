From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chirp: 20190429 -> 20190511
Date: Sat, 11 May 2019 07:50:14 +0000
Message-ID: <61279.patch.e32f9ae14ce5@nixpkgs.nixlore.dev>
In-Reply-To: <61279@nixpkgs.nixlore.dev>
References: <61279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61279/commits/e32f9ae14ce5ba110a3451cc31d68154845086a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/chirp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/radio/chirp/default.nix b/pkgs/applications/radio/chirp/default.nix
index 4e91fe653948..1c6d0478f76c 100644
--- a/pkgs/applications/radio/chirp/default.nix
+++ b/pkgs/applications/radio/chirp/default.nix
@@ -3,16 +3,16 @@
 
 stdenv.mkDerivation rec {
   pname = "chirp-daily";
-  version = "20190429";
+  version = "20190511";
 
   src = fetchurl {
     url = "https://trac.chirp.danplanet.com/chirp_daily/daily-${version}/${pname}-${version}.tar.gz";
-    sha256 = "1x8axzd7ll205waf9wbh7mp7gqis6clxszlip40gl10x5as6xyp0";
+    sha256 = "1k5smkzkvbr4d8gbl1yczf2i5xrdkgk6i8pmwnlfghzcgy8n4jzj";
   };
 
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [
-    pyserial pygtk libxml2Python libxslt pyserial
+    pyserial pygtk libxml2Python libxslt
   ];
 
   installPhase = ''
