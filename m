From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] pythonPackages.slixmpp: refactor move to python-modules
Date: Wed, 17 Oct 2018 16:01:24 +0000
Message-ID: <48633.patch.591e9c21489a@nixpkgs.nixlore.dev>
In-Reply-To: <48633@nixpkgs.nixlore.dev>
References: <48633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48633/commits/591e9c21489a2655fa323fc741de515b64ddee8e
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slixmpp/default.nix | 9 +++++----
 pkgs/top-level/python-packages.nix                  | 2 +-
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/slixmpp/default.nix b/pkgs/development/python-modules/slixmpp/default.nix
index 0a8e5accea87..88c43bce2970 100644
--- a/pkgs/development/python-modules/slixmpp/default.nix
+++ b/pkgs/development/python-modules/slixmpp/default.nix
@@ -1,12 +1,13 @@
-{ lib, buildPythonPackage, pythonOlder, fetchurl, aiodns, pyasn1, pyasn1-modules, gnupg }:
+{ lib, buildPythonPackage, fetchPypi, pythonOlder, fetchurl, aiodns, pyasn1, pyasn1-modules, gnupg }:
+
 buildPythonPackage rec {
-  name = "slixmpp-${version}";
+  pname = "slixmpp";
   version = "1.4.0";
 
   disabled = pythonOlder "3.4";
 
-  src = fetchurl {
-    url = "mirror://pypi/s/slixmpp/${name}.tar.gz";
+  src = fetchPypi {
+    inherit pname version;
     sha256 = "155qxx4xlkkjb4hphc09nsi2mi4xi3m2akg0z7064kj3nbzkwjn2";
   };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fd96843d933d..9cba5f5a9d22 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2951,7 +2951,7 @@ in {
 
   sleekxmpp = callPackage ../development/python-modules/sleekxmpp { };
 
-  slixmpp = callPackage ../development/python-modules/slixmpp {};
+  slixmpp = callPackage ../development/python-modules/slixmpp { };
 
   netaddr = buildPythonPackage rec {
     pname = "netaddr";
