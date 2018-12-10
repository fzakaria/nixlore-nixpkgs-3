From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.geopy: from 1.11 -> 1.18
Date: Mon, 10 Dec 2018 18:05:20 +0000
Message-ID: <51839.patch.ca8c5bc021c8@nixpkgs.nixlore.dev>
In-Reply-To: <51839@nixpkgs.nixlore.dev>
References: <51839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51839/commits/ca8c5bc021c8ba4f1c227ff9b47b9af2397d79d9
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geopy/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/geopy/default.nix b/pkgs/development/python-modules/geopy/default.nix
index 160a519ee104..299a182d6c06 100644
--- a/pkgs/development/python-modules/geopy/default.nix
+++ b/pkgs/development/python-modules/geopy/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , isPy27
+, geographiclib
 , mock
 , tox
 , pylint
@@ -9,17 +10,17 @@
 
 buildPythonPackage rec {
   pname = "geopy";
-  version = "1.11.0";
+  version = "1.18.0";
   disabled = !isPy27;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "04j1lxcsfyv03h0n0q7p2ig7a4n13x4x20fzxn8bkazpx6lyal22";
+    sha256 = "e448b41932985d71329d6caba5d95be53207c49b74e88acd651fb7b9c6896750";
   };
 
   doCheck = false;  # too much
 
-  buildInputs = [ mock tox pylint ];
+  buildInputs = [ geographiclib mock tox pylint ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/geopy/geopy";
