From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gputils: clean up, fix homepage url
Date: Tue, 17 Jul 2018 15:31:53 +0000
Message-ID: <43673.patch.e6a721ed6076@nixpkgs.nixlore.dev>
In-Reply-To: <43673@nixpkgs.nixlore.dev>
References: <43673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43673/commits/e6a721ed6076d900deb5644ac7d881220e3770ba
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/gputils/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/gputils/default.nix b/pkgs/development/tools/misc/gputils/default.nix
index dc736e2e89ce..aaaee20b81a8 100644
--- a/pkgs/development/tools/misc/gputils/default.nix
+++ b/pkgs/development/tools/misc/gputils/default.nix
@@ -1,16 +1,18 @@
 { stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
-  version = "1.5.0-1";
   name = "gputils-${version}";
+  version = "1.5.0-1";
+
   src = fetchurl {
     url = "mirror://sourceforge/gputils/${name}.tar.bz2";
     sha256 = "055v83fdgqljprapf7rmh8x66mr13fj0qypj49xba5spx0ca123g";
   };
+
   meta = with stdenv.lib; {
-    homepage = http://sdcc.sourceforge.net/;
+    homepage = https://gputils.sourceforge.io/;
     license = licenses.gpl2;
+    maintainers = with maintainers; [ yorickvp ];
     platforms = platforms.linux;
-    maintainers = [ maintainers.yorickvp ];
   };
 }
