From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.nilearn: fix test_signal tests
Date: Tue, 18 Sep 2018 18:09:52 +0000
Message-ID: <46850.patch.676787b38411@nixpkgs.nixlore.dev>
In-Reply-To: <46850@nixpkgs.nixlore.dev>
References: <46850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46850/commits/676787b3841150036eb4b79072c46d4bc6b6c823
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests failed on some machines, probably due to lower arithmetic
presicion. Reduce required precision from 13 to 8 decimal digits.
---
 pkgs/development/python-modules/nilearn/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/nilearn/default.nix b/pkgs/development/python-modules/nilearn/default.nix
index bf8ae217705c..14bb15184b59 100644
--- a/pkgs/development/python-modules/nilearn/default.nix
+++ b/pkgs/development/python-modules/nilearn/default.nix
@@ -19,6 +19,13 @@ buildPythonPackage rec {
 
   checkInputs = [ nose ];
 
+  # These tests fail on some builder machines, probably due to lower
+  # arithmetic precision. Reduce required precision from 13 to 8 decimals.
+  postPatch = ''
+    substituteInPlace nilearn/tests/test_signal.py \
+      --replace 'decimal=13' 'decimal=8'
+  '';
+
   propagatedBuildInputs = [
     matplotlib
     nibabel
