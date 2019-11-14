From: =?utf-8?q?Jakub_Fi=C5=A1er?= <jakub@ufiseru.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackage.ovirt-engine-sdk: init at 4.3.3
Date: Thu, 14 Nov 2019 00:18:02 +0000
Message-ID: <73372.patch.05a12e678c2f@nixpkgs.nixlore.dev>
In-Reply-To: <73372@nixpkgs.nixlore.dev>
References: <73372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73372/commits/05a12e678c2f781bf489bcdb31519f990bc8dc5d
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/ovirt-engine-sdk/default.nix | 6 +++---
 pkgs/top-level/python-packages.nix                          | 4 +++-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ovirt-engine-sdk/default.nix b/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
index aa7f99aa23e8..5bd4d7dd55c3 100644
--- a/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
+++ b/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, pkgs }:
+{ lib, buildPythonPackage, fetchPypi, pkgs, libxml2Python }:
 
 buildPythonPackage rec {
   pname = "ovirt-engine-sdk-python";
@@ -15,11 +15,11 @@ buildPythonPackage rec {
     pycurl 
     six 
     enum34
-    pkgs.libxml2
+    libxml2Python
   ];
 
   prePatch = ''
-    substituteInPlace setup.py --replace "/usr/include/libxml2" "${pkgs.libxml2.dev}/include/libxml2"
+    substituteInPlace setup.py --replace "/usr/include/libxml2" "${lib.getDev libxml2Python}/include/libxml2"
   '';
 
   meta = with lib; {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e1882b9b6e29..34b2e5acc15e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -834,7 +834,9 @@ in {
 
   outcome = callPackage ../development/python-modules/outcome {};
 
-  ovirt-engine-sdk = callPackage ../development/python-modules/ovirt-engine-sdk {};
+  ovirt-engine-sdk = callPackage ../development/python-modules/ovirt-engine-sdk {
+    inherit (pkgs) libxml2;
+  };
 
   ovito = toPythonModule (pkgs.libsForQt5.callPackage ../development/python-modules/ovito {
       pythonPackages = self;
