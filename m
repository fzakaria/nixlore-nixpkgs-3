From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kindlegen: Use unzip where necessary
Date: Tue, 16 Jan 2018 13:21:50 +0000
Message-ID: <33934.patch.2332e8b0d9f1@nixpkgs.nixlore.dev>
In-Reply-To: <33934@nixpkgs.nixlore.dev>
References: <33934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33934/commits/2332e8b0d9f15aeac39b164977008a8cd35cd7c1
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/kindlegen/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/kindlegen/default.nix b/pkgs/tools/typesetting/kindlegen/default.nix
index 159119a8a710..4e9a40239bfe 100644
--- a/pkgs/tools/typesetting/kindlegen/default.nix
+++ b/pkgs/tools/typesetting/kindlegen/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv }:
+{ fetchurl, stdenv, unzip }:
 
 let
   version = "2.9";
@@ -32,6 +32,8 @@ in stdenv.mkDerivation rec {
 
   sourceRoot = ".";
 
+  nativeBuildInputs = stdenv.lib.optional (stdenv.lib.hasSuffix ".zip" url) unzip;
+
   installPhase = ''
     mkdir -p $out/bin $out/share/kindlegen/doc
     install -m755 kindlegen $out/bin/kindlegen
