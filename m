From: "Eduard Bachmakov" <e.bachmakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qt-creator: 3.2.1 -> 3.3.0
Date: Thu, 01 Jan 2015 23:43:38 +0000
Message-ID: <5524.patch.642973f72a8a@nixpkgs.nixlore.dev>
In-Reply-To: <5524@nixpkgs.nixlore.dev>
References: <5524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5524/commits/642973f72a8a4dccb3c45c7db938f8cf451db4f2
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TODO: unbreak documentation
---
 pkgs/development/qtcreator/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/qtcreator/default.nix b/pkgs/development/qtcreator/default.nix
index 47564a112ee4..f47ecee68565 100644
--- a/pkgs/development/qtcreator/default.nix
+++ b/pkgs/development/qtcreator/default.nix
@@ -1,10 +1,10 @@
-{ stdenv, fetchurl, qtLib, sdkBuild ? false, withDocumentation ? true }:
+{ stdenv, fetchurl, qtLib, sdkBuild ? false, withDocumentation ? false }:
 
 with stdenv.lib;
 
 let
-  baseVersion = "3.2";
-  revision = "1";
+  baseVersion = "3.3";
+  revision = "0";
   version = "${baseVersion}.${revision}";
 in
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://download.qt-project.org/official_releases/qtcreator/${baseVersion}/${version}/qt-creator-opensource-src-${version}.tar.gz";
-    sha256 = "0kp7czn9mzncdpq8bx15s3sy13g4xlcdz7y7zy0s9350g4ijs8fx";
+    sha256 = "0njjj3ixmpmm8vyys2wvz7k4vpl6aqqzhis02dczk5dbby0wi997";
   };
 
   # This property can be used in a nix development environment to refer to the Qt package
