From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.drmaa: init at 0.7.9
Date: Wed, 21 Nov 2018 23:58:41 +0000
Message-ID: <50900.patch.1870492cce71@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900/commits/1870492cce715314a48d1c08432bf3b0874d3fec
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/drmaa/default.nix          | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/drmaa/default.nix

diff --git a/pkgs/development/python-modules/drmaa/default.nix b/pkgs/development/python-modules/drmaa/default.nix
new file mode 100644
index 000000000000..2e049ffd9e6a
--- /dev/null
+++ b/pkgs/development/python-modules/drmaa/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildPythonPackage, fetchPypi, python }:
+
+buildPythonPackage rec {
+  pname = "drmaa";
+  version = "0.7.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0hjmkyfdlbpw84gl0bra352ir3a68q77p3gknb0dah7wibchqm0j";
+  };
+
+  doCheck = false; # testing requires a specific DRMAA system running
+
+  meta = with lib; {
+    description = "Python wrapper around the C DRMAA library";
+    homepage = https://github.com/pygridtools/drmaa-python;
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c5870b529c1..efb940ca0f58 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -328,6 +328,8 @@ in {
 
   diff-match-patch = callPackage ../development/python-modules/diff-match-patch { };
 
+  drmaa = callPackage ../development/python-modules/drmaa { };
+
   eradicate = callPackage ../development/python-modules/eradicate {  };
 
   fido2 = callPackage ../development/python-modules/fido2 {  };
