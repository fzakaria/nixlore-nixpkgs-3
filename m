From: "Georges Dubus" <georges.dubus@compiletoi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silver-searcher: updated to 0.19.2
Date: Mon, 03 Feb 2014 16:43:38 +0000
Message-ID: <1667.patch.81f21210e95a@nixpkgs.nixlore.dev>
In-Reply-To: <1667@nixpkgs.nixlore.dev>
References: <1667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1667/commits/81f21210e95a58db89877aaf8d6e7e2e59d63d62
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixed the "libgcc_s.so.1 must be installed for pthread_cancel to
work" problem.
---
 pkgs/tools/text/silver-searcher/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/silver-searcher/default.nix b/pkgs/tools/text/silver-searcher/default.nix
index adc8d9ec4860..e8a1ee96505c 100644
--- a/pkgs/tools/text/silver-searcher/default.nix
+++ b/pkgs/tools/text/silver-searcher/default.nix
@@ -1,15 +1,17 @@
 {stdenv, fetchgit, autoreconfHook, pkgconfig, pcre, zlib, lzma}:
 
-let release = "0.19.1"; in
+let release = "0.19.2"; in
 stdenv.mkDerivation {
   name = "silver-searcher-${release}";
 
   src = fetchgit {
     url = "https://github.com/ggreer/the_silver_searcher.git";
     rev = "refs/tags/${release}";
-    sha256 = "1km3ap74mls7vkp6si4f302zb1ifmldipjyfw2z9akqpvr3n44p9";
+    sha256 = "b6993e077f650eb0976cbc924640665fa9b2499a899ecba5a6cad5cf9addfdff";
   };
 
+  NIX_LDFLAGS = "-lgcc_s";
+
   buildInputs = [ autoreconfHook pkgconfig pcre zlib lzma ];
 
   meta = {
