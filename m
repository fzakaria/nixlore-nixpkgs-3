From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zmq: fix checking
Date: Thu, 20 Nov 2014 02:17:14 +0000
Message-ID: <5059.patch.c0c9065a6e8f@nixpkgs.nixlore.dev>
In-Reply-To: <5059@nixpkgs.nixlore.dev>
References: <5059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5059/commits/c0c9065a6e8fc949dab0ba4940922488a21e7d77
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/zeromq/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/zeromq/default.nix b/pkgs/servers/zeromq/default.nix
index 15d453321fb9..9951d612a822 100644
--- a/pkgs/servers/zeromq/default.nix
+++ b/pkgs/servers/zeromq/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, fetchpatch }:
 
 stdenv.mkDerivation rec {
   name = "zeromq";
@@ -9,6 +9,13 @@ stdenv.mkDerivation rec {
     sha256 = "e8e6325abe2ede0a9fb3d1abbe425d8a7911f6ac283652ee49b36afbb0164d60";
   };
 
+  # https://github.com/zeromq/libzmq/pull/1260
+  patches = [ (fetchpatch {
+                url = https://github.com/zeromq/libzmq/commit/32b2d3034b04a54118bc95c3f83ea5af78f9de41.diff;
+                sha256 = "07vflr6xi5lrvbliknhr58fahv1f9qnz9dbfz12g83nx1mbvjv5d";
+              })
+            ];
+
   doCheck = true;
 
   meta = {
