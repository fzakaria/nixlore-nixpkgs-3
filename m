From: "Markus Schmidl" <markus.schmidl@mailbox.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.lazy_import: run pytest
Date: Thu, 10 Oct 2019 17:50:24 +0000
Message-ID: <70921.patch.d457f1bfb497@nixpkgs.nixlore.dev>
In-Reply-To: <70921@nixpkgs.nixlore.dev>
References: <70921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70921/commits/d457f1bfb497b064095127de59ade0b2535d89ae
X-GitHub-Login: marenz2569
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lazy_import/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lazy_import/default.nix b/pkgs/development/python-modules/lazy_import/default.nix
index 8af4dad5a9bf..f15182f558b3 100644
--- a/pkgs/development/python-modules/lazy_import/default.nix
+++ b/pkgs/development/python-modules/lazy_import/default.nix
@@ -7,8 +7,6 @@ buildPythonPackage rec {
   pname = "lazy_import";
   version = "0.2.2";
 
-  disabled = pythonOlder "2.7" || (isPy3k && pythonOlder "3.4");
-
   src = fetchPypi {
     inherit pname version;
     sha256 = "0gca9xj60qr3aprj9qdc66crr4r7hl8wzv6gc9y40nclazwawj91";
@@ -23,6 +21,11 @@ buildPythonPackage rec {
     six
   ];
 
+  checkPhase = ''
+    cd lazy_import
+    pytest --boxed
+  '';
+
   meta = with stdenv.lib; {
     description = "lazy_import provides a set of functions that load modules, and related attributes, in a lazy fashion.";
     homepage = https://github.com/mnmelo/lazy_import;
