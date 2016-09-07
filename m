From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sdformat: change ruby dependency from 1.9 to 2.2
Date: Wed, 07 Sep 2016 05:34:38 +0000
Message-ID: <18385.patch.916f90ce01af@nixpkgs.nixlore.dev>
In-Reply-To: <18385@nixpkgs.nixlore.dev>
References: <18385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18385/commits/916f90ce01afe6e03b8ccbf5f0b18a80559b2bb6
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sdformat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/sdformat/default.nix b/pkgs/development/libraries/sdformat/default.nix
index a81ba17a3f5b..ce0263879e5d 100644
--- a/pkgs/development/libraries/sdformat/default.nix
+++ b/pkgs/development/libraries/sdformat/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, cmake, boost, ruby_1_9, ignition, tinyxml
+{ stdenv, fetchurl, cmake, boost, ruby_2_2, ignition, tinyxml
   , name ? "sdformat-${version}"
   , version ? "4.0.0" # versions known to work with this expression include 3.7.0
   , srchash-sha256 ? "b0f94bb40b0d83e35ff250a7916fdfd6df5cdc1e60c47bc53dd2da5e2378163e"
@@ -6,7 +6,7 @@
   }:
 
 let 
-  ruby = ruby_1_9;
+  ruby = ruby_2_2;
 in
 stdenv.mkDerivation rec {
   src = fetchurl { 
