From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] librepcb: use fetchFromGitHub; set qmakeFlags
Date: Mon, 08 Jan 2018 22:26:33 +0000
Message-ID: <33630.patch.2c332380b565@nixpkgs.nixlore.dev>
In-Reply-To: <33630@nixpkgs.nixlore.dev>
References: <33630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33630/commits/2c332380b565fe1f088a3437e09546186192092e
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/librepcb/default.nix  | 55 ++++++++++---------
 1 file changed, 29 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
index c57365625ff2..be491a81ebe3 100644
--- a/pkgs/applications/science/electronics/librepcb/default.nix
+++ b/pkgs/applications/science/electronics/librepcb/default.nix
@@ -1,29 +1,32 @@
-{ stdenv, fetchgit, qtbase, qttools, qmake, mesa, openssl, zlib }:
+{ stdenv, fetchFromGitHub, qtbase, qttools, qmake, mesa, openssl, zlib }:
 
 stdenv.mkDerivation rec {
-	name = "librepcb-unstable";
-	version = "2017-12-29";
-	src = fetchgit {
-		url = "git://github.com/LibrePCB/LibrePCB";
-		rev = "4efb06fa42755abc5e606da4669cc17e8de2f8c6";
-		sha256 = "0r33fm1djqpy0dzvnf5gv2dfh5nj2acaxb7w4cn8yxdgrazjf7ak";
-	};
-
-	enableParallelBuilding=true;
-
-	nativeBuildInputs = [ qmake qttools qtbase ];
-
-	patches = [ ./fix-2017-12.patch ];
-
-	#recursive qmake building is required -> therefore this line is required (qmake -r)
-	preBuild = "mkdir build && cd build && qmake -r ../librepcb.pro PREFIX=$out QMAKE_LRELEASE=${stdenv.lib.getDev qttools.dev}/bin/lrelease";
-
-	meta = with stdenv.lib; {
-		description = "A free EDA software to develop printed circuit boards";
-		homepage = http://librepcb.org/;
-		maintainers = with maintainers; [ luz ];
-		license = licenses.gpl3;
-		platforms = platforms.linux;
-	};
-}
+  name = "librepcb-${version}";
+  version = "2017-12-29";
+
+  src = fetchFromGitHub {
+    owner = "LibrePCB";
+    repo = "LibrePCB";
+    fetchSubmodules = true;
+    rev = "4efb06fa42755abc5e606da4669cc17e8de2f8c6";
+    sha256 = "0r33fm1djqpy0dzvnf5gv2dfh5nj2acaxb7w4cn8yxdgrazjf7ak";
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ qmake qttools ];
 
+  buildInputs = [ qtbase ];
+
+  patches = [ ./fix-2017-12.patch ];
+
+  qmakeFlags = ["-r"];
+
+  meta = with stdenv.lib; {
+    description = "A free EDA software to develop printed circuit boards";
+    homepage = http://librepcb.org/;
+    maintainers = with maintainers; [ luz ];
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+  };
+}
