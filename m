From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pandas: 0.24.2 -> 0.25
Date: Mon, 22 Jul 2019 12:55:40 +0000
Message-ID: <65264.patch.e75026f16b23@nixpkgs.nixlore.dev>
In-Reply-To: <65264@nixpkgs.nixlore.dev>
References: <65264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65264/commits/e75026f16b23d6bdbb34718889768a93523bedfb
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drops python2 support
https://pandas.pydata.org/pandas-docs/stable/whatsnew/v0.25.0.html
---
 pkgs/development/python-modules/pandas/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index 7416717585f1..9cb8094d4517 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -1,6 +1,7 @@
 { buildPythonPackage
 , fetchPypi
 , python
+, pythonOlder
 , stdenv
 , pytest
 , glibcLocales
@@ -30,11 +31,11 @@ let
 
 in buildPythonPackage rec {
   pname = "pandas";
-  version = "0.24.2";
+  version = "0.25.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "18imlm8xbhcbwy4wa957a1fkamrcb0z988z006jpfda3ki09z4ag";
+    sha256 = "15grgprsisq5rzkvy7bq0myi0rhb8cb41ylfg4iaa7jv5nnl2hwi";
   };
 
   checkInputs = [ pytest glibcLocales moto hypothesis ];
@@ -89,6 +90,8 @@ in buildPythonPackage rec {
     "test_clipboard"
   ]);
 
+  disabled = pythonOlder "3.5";
+
   doCheck = !stdenv.isAarch64; # upstream doesn't test this architecture
 
   checkPhase = ''
