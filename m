From: "Dima" <dgoldin+github@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.h11: fixing build
Date: Thu, 12 Sep 2019 21:20:36 +0000
Message-ID: <68617.patch.97982cdad8a1@nixpkgs.nixlore.dev>
In-Reply-To: <68617@nixpkgs.nixlore.dev>
References: <68617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68617/commits/97982cdad8a1140861bba1fed988b91b892eed51
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a broken test-case with more recent pytest versions.
See https://github.com/python-hyper/h11/issues/86
---
 pkgs/development/python-modules/h11/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/h11/default.nix b/pkgs/development/python-modules/h11/default.nix
index 42ebf1b81da7..e1898677e4bc 100644
--- a/pkgs/development/python-modules/h11/default.nix
+++ b/pkgs/development/python-modules/h11/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi, pytest }:
+{ lib, buildPythonPackage, fetchPypi, fetchpatch, pytest }:
 
 buildPythonPackage rec {
   pname = "h11";
@@ -11,6 +11,16 @@ buildPythonPackage rec {
 
   checkInputs = [ pytest ];
 
+  patches = [
+    # This fixes a broken test case in 0.9.0 with newer versions of pytest,
+    # when this package version is bumped to >0.9.0 it can likely be dropped.
+    # https://github.com/python-hyper/h11/issues/86
+    ( fetchpatch {
+      url = "https://github.com/python-hyper/h11/commit/cc0c63ed9b67f4ee71f087406008be3443712f6c.patch";
+      sha256 = "05ff4fp89xl62ip16w7f4dcw0grvkwyq5d8wzlknsahbxy5f7a8h";
+    })
+  ];
+
   checkPhase = ''
     py.test
   '';
