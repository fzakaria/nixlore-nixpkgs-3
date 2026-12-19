From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [Backport release-26.05] python3Packages.osxphotos: patch CVE-2026-151931
Date: Sat, 19 Dec 2026 01:20:04 +0000
Message-ID: <604467.patch.2d4a8be51423@nixpkgs.nixlore.dev>
In-Reply-To: <604467@nixpkgs.nixlore.dev>
References: <604467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604467/commits/2d4a8be5142319f9d8b56534585695f435d1fd84
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37b240d)
---
 .../python-modules/osxphotos/default.nix           | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/osxphotos/default.nix b/pkgs/development/python-modules/osxphotos/default.nix
index 6b1c02676856..9abcac8eecbd 100644
--- a/pkgs/development/python-modules/osxphotos/default.nix
+++ b/pkgs/development/python-modules/osxphotos/default.nix
@@ -3,6 +3,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   setuptools,
 
   beautifulsoup4,
@@ -16,6 +17,7 @@
   packaging,
   pathvalidate,
   pip,
+  psutil,
   ptpython,
   pytimeparse2,
   pyyaml,
@@ -51,6 +53,16 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-aX+4wgjqWxoIez/pJ7ioes5OTHFijztSFTvTxdND6Eo=";
   };
 
+  patches = [
+    # https://github.com/RhetTbull/osxphotos/issues/2339
+    (fetchpatch2 {
+      name = "CVE-2026-151931.patch";
+      url = "https://github.com/RhetTbull/osxphotos/commit/a26af51168f7fb4c9eba50aeff7673182556536f.patch?full_index=1";
+      excludes = [ "tests/test_exiftool.py" ];
+      hash = "sha256-CKMiLHmJ8MzPwB0cx2UhS8F76g6zzVPvs2LNCfU2Y2c=";
+    })
+  ];
+
   build-system = [ setuptools ];
   dependencies = [
     beautifulsoup4
@@ -64,6 +76,7 @@ buildPythonPackage (finalAttrs: {
     packaging
     pathvalidate
     pip
+    psutil
     ptpython
     pytimeparse2
     pyyaml
@@ -90,6 +103,7 @@ buildPythonPackage (finalAttrs: {
     "rich"
     "textx"
     "tenacity"
+    "whenever"
   ];
 
   pythonImportsCheck = [ "osxphotos" ];
