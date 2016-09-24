From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] bazaar: use buildPythonApplication
Date: Sat, 24 Sep 2016 00:35:25 +0000
Message-ID: <18907.patch.d899226d83ff@nixpkgs.nixlore.dev>
In-Reply-To: <18907@nixpkgs.nixlore.dev>
References: <18907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18907/commits/d899226d83ffc71dc2163b397005ee0182b174d9
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/bazaar/default.nix           | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/version-management/bazaar/default.nix b/pkgs/applications/version-management/bazaar/default.nix
index 29dee3f03c57..689daef45ef5 100644
--- a/pkgs/applications/version-management/bazaar/default.nix
+++ b/pkgs/applications/version-management/bazaar/default.nix
@@ -1,6 +1,6 @@
 { stdenv, fetchurl, pythonPackages }:
 
-stdenv.mkDerivation rec {
+pythonPackages.buildPythonApplication rec {
   version = "2.7";
   release = ".0";
   name = "bazaar-${version}${release}";
@@ -10,10 +10,10 @@ stdenv.mkDerivation rec {
     sha256 = "1cysix5k3wa6y7jjck3ckq3abls4gvz570s0v0hxv805nwki4i8d";
   };
 
-  buildInputs = [ pythonPackages.python pythonPackages.wrapPython ];
-
   # Readline support is needed by bzrtools.
-  pythonPath = [ pythonPackages.readline ];
+  propagatedBuildInputs = [ pythonPackages.python.modules.readline ];
+
+  doCheck = false;
 
   # Bazaar can't find the certificates alone
   patches = [ ./add_certificates.patch ];
@@ -22,11 +22,6 @@ stdenv.mkDerivation rec {
       --subst-var-by certPath /etc/ssl/certs/ca-certificates.crt
   '';
 
-  installPhase = ''
-    python setup.py install --prefix=$out
-    wrapPythonPrograms
-  '';
-
   meta = {
     homepage = http://bazaar-vcs.org/;
     description = "A distributed version control system that Just Works";
