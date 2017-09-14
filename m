From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] PyWebDAV: Fix src url
Date: Thu, 14 Sep 2017 17:27:14 +0000
Message-ID: <29383.patch.1f1546d1f09e@nixpkgs.nixlore.dev>
In-Reply-To: <29383@nixpkgs.nixlore.dev>
References: <29383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29383/commits/1f1546d1f09e28237c6fcfcd7d97b9ba0e59d9c3
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pywebdav/default.nix          | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pywebdav/default.nix b/pkgs/development/python-modules/pywebdav/default.nix
index a69c8568aca6..c228e44f893f 100644
--- a/pkgs/development/python-modules/pywebdav/default.nix
+++ b/pkgs/development/python-modules/pywebdav/default.nix
@@ -1,18 +1,18 @@
-{ lib, fetchurl, buildPythonPackage, isPy3k }:
+{ stdenv, fetchPypi, buildPythonPackage, isPy3k }:
 
 buildPythonPackage rec {
-  pname = "pywebdav";
-  name = "${pname}-${version}";
+  pname = "PyWebDAV";
   version = "0.9.8";
+  name = "${pname}-${version}";
   disabled = isPy3k;
-  src = fetchurl {
-    url = "mirror://pypi/p/pywebdav/${name}.tar.gz";
+  src = fetchPypi {
+    inherit pname version;
     sha256 = "1v10vg79h85milnq8w7yd75qq5z6297ywkn9b2kxajldzwqxn3ji";
   };
-  meta = {
+  meta = with stdenv.lib; {
     homepage = http://code.google.com/p/pywebdav/;
     description = "WebDAV library including a standalone server for python";
-    maintainers = with lib.maintainers; [ johbo ];
-    license = lib.licenses.gpl2Plus;
+    maintainers = with maintainers; [ johbo ];
+    license = licenses.gpl2Plus;
   };
 }
