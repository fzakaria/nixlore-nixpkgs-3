From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python.pkgs.rawkit: add patch for python37 compatibility
Date: Mon, 04 Mar 2019 01:00:11 +0000
Message-ID: <56794.patch.35848d284b4d@nixpkgs.nixlore.dev>
In-Reply-To: <56794@nixpkgs.nixlore.dev>
References: <56794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56794/commits/35848d284b4d2ff8b5ebbb788104d2c170f76578
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rawkit/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rawkit/default.nix b/pkgs/development/python-modules/rawkit/default.nix
index e8be12b26696..6bee2bf1b0a3 100644
--- a/pkgs/development/python-modules/rawkit/default.nix
+++ b/pkgs/development/python-modules/rawkit/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchPypi, buildPythonPackage
+{ stdenv, fetchPypi, buildPythonPackage, fetchpatch
 , libraw
 , pytest, mock }:
 
@@ -11,6 +11,14 @@ buildPythonPackage rec {
     sha256 = "0vrhrpr70i61y5q5ysk341x1539ff1q1k82g59zq69lv16s0f76s";
   };
 
+  patches = [
+    # Python 3.7 compatibility
+    (fetchpatch {
+      url = https://github.com/photoshell/rawkit/commit/663e90afa835d398aedd782c87b8cd0bff64bc9f.patch;
+      sha256 = "1cdw0x9bgk0b5jnpjnmd8jpbaryarr3cjqizq44366qh3l0jycxy";
+    })
+  ];
+
   buildInputs = [ libraw ];
 
   checkInputs = [ pytest mock ];
