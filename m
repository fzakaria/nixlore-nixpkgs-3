From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] xlslib: update package
Date: Mon, 02 Feb 2015 19:05:56 +0000
Message-ID: <6107.patch.a62048721307@nixpkgs.nixlore.dev>
In-Reply-To: <6107@nixpkgs.nixlore.dev>
References: <6107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6107/commits/a6204872130788d9ccbdbd015aa1f6b6b097ea44
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xlslib/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/xlslib/default.nix b/pkgs/development/libraries/xlslib/default.nix
index 760f9cdc5745..602e71150174 100644
--- a/pkgs/development/libraries/xlslib/default.nix
+++ b/pkgs/development/libraries/xlslib/default.nix
@@ -1,15 +1,15 @@
-{ stdenv, fetchurl, unzip }:
+{ stdenv, fetchurl, autoreconfHook, unzip }:
 
 stdenv.mkDerivation rec {
-  version = "2.4.0";
+  version = "2.5.0";
   name = "xlslib-${version}";
 
   src = fetchurl {
     url = "mirror://sourceforge/xlslib/xlslib-package-${version}.zip";
-    sha256 = "0h7qhxcc55cz3jvrfv4scjnzf5w9g97wigyviandi4ag54qjxjdc";
+    sha256 = "1wx3jbpkz2rvgs45x6mwawamd1b2llb0vn29b5sr0rfxzx9d1985";
   };
 
-  nativeBuildInputs = [ unzip ];
+  nativeBuildInputs = [ unzip autoreconfHook ];
 
   setSourceRoot = "export sourceRoot=xlslib/xlslib";
 
