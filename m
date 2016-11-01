From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tinyxml-2: 3.0.0 -> 4.0.1
Date: Tue, 01 Nov 2016 15:09:18 +0000
Message-ID: <20057.patch.98d1bb9e6e63@nixpkgs.nixlore.dev>
In-Reply-To: <20057@nixpkgs.nixlore.dev>
References: <20057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20057/commits/98d1bb9e6e63a027123d02d6f21005947cd2a515
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/tinyxml-2/default.nix           | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/tinyxml-2/default.nix b/pkgs/development/libraries/tinyxml-2/default.nix
index 6c77f6a004a1..9011d33e9222 100644
--- a/pkgs/development/libraries/tinyxml-2/default.nix
+++ b/pkgs/development/libraries/tinyxml-2/default.nix
@@ -1,15 +1,22 @@
-{ stdenv, fetchurl, cmake }:
-let version = "3.0.0";
-in stdenv.mkDerivation rec {
+{ stdenv, fetchFromGitHub, cmake }:
+
+stdenv.mkDerivation rec {
   name = "tinyxml-2-${version}";
-  src = fetchurl {
-    url = "https://github.com/leethomason/tinyxml2/archive/${version}.tar.gz";
-    sha256 = "0ispg7ngkry8vhzzawbq42y8gkj53xjipkycw0rkhh487ras32hj";
+  version = "4.0.1";
+
+  src = fetchFromGitHub {
+    repo = "tinyxml2";
+    owner = "leethomason";
+    rev = version;
+    sha256 = "1a0skfi8rzk53qcxbv88qlvhlqzvsvg4hm20dnx4zw7vrn6anr9y";
   };
 
   nativeBuildInputs = [ cmake ];
 
   meta = {
+    description = "A simple, small, efficient, C++ XML parser";
+    homepage = http://www.grinninglizard.com/tinyxml2/index.html;
     platforms = stdenv.lib.platforms.unix;
+    license = stdenv.lib.licenses.zlib;
   };
 }
