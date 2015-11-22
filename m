From: "Mitch Tishmack" <mitch.tishmack@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librsync needs --std=gnu89 due to use of inline
Date: Sun, 22 Nov 2015 20:11:25 +0000
Message-ID: <11211.patch.0ac6d3d1465b@nixpkgs.nixlore.dev>
In-Reply-To: <11211@nixpkgs.nixlore.dev>
References: <11211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11211/commits/0ac6d3d1465bf44c903df8f51aaf38a75f089c17
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, if compiled with clang, all static functions do not end
up in the resultant shared library due to clang defaulting to c99.

The simple fix is to adjust CFLAGS, otherwise one needs to patch
a lot of inline's away needlessly.
---
 pkgs/development/libraries/librsync/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/librsync/default.nix b/pkgs/development/libraries/librsync/default.nix
index c5a7a7202e2c..2e3df7cf9e05 100644
--- a/pkgs/development/libraries/librsync/default.nix
+++ b/pkgs/development/libraries/librsync/default.nix
@@ -3,7 +3,7 @@
 stdenv.mkDerivation rec {
   name = "librsync-${version}";
   version = "1.0.0";
-  
+
   src = fetchFromGitHub {
     owner = "librsync";
     repo = "librsync";
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = if stdenv.isCygwin then "--enable-static" else "--enable-shared";
 
+  CFLAGS = "-std=gnu89";
+
   crossAttrs = {
     dontStrip = true;
   };
