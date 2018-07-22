From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyocr: use correct tesseract outputs
Date: Sun, 22 Jul 2018 15:05:31 +0000
Message-ID: <43973.patch.d9bac122c302@nixpkgs.nixlore.dev>
In-Reply-To: <43973@nixpkgs.nixlore.dev>
References: <43973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43973/commits/d9bac122c3020348f8a163b7448da4231b598c56
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyocr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyocr/default.nix b/pkgs/development/python-modules/pyocr/default.nix
index c30d80a00155..2ab1c5e53160 100644
--- a/pkgs/development/python-modules/pyocr/default.nix
+++ b/pkgs/development/python-modules/pyocr/default.nix
@@ -18,9 +18,9 @@ buildPythonPackage rec {
 
   NIX_CUNEIFORM_CMD = "${cuneiform}/bin/cuneiform";
   NIX_CUNEIFORM_DATA = "${cuneiform}/share/cuneiform";
-  NIX_LIBTESSERACT_PATH = "${tesseract}/lib/libtesseract.so";
-  NIX_TESSDATA_PREFIX = "${tesseract}/share/tessdata";
-  NIX_TESSERACT_CMD = "${tesseract}/bin/tesseract";
+  NIX_LIBTESSERACT_PATH = "${tesseract.lib}/lib/libtesseract.so";
+  NIX_TESSDATA_PREFIX = "${tesseract.data}/share/tessdata";
+  NIX_TESSERACT_CMD = "${tesseract.bin}/bin/tesseract";
 
   patches = [ ./paths.patch ];
 
