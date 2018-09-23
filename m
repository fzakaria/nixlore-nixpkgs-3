From: "Michael Roitzsch" <reactorcontrol@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] idiomatic optional string
Date: Sun, 23 Sep 2018 12:07:43 +0000
Message-ID: <47214.patch.4cec97631161@nixpkgs.nixlore.dev>
In-Reply-To: <47214@nixpkgs.nixlore.dev>
References: <47214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47214/commits/4cec97631161db30675467d90c333271331c5b70
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use stdenv.lib.optionalString instead of an if statement
---
 pkgs/development/libraries/podofo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/podofo/default.nix b/pkgs/development/libraries/podofo/default.nix
index 05c2451e844d..acf531390226 100644
--- a/pkgs/development/libraries/podofo/default.nix
+++ b/pkgs/development/libraries/podofo/default.nix
@@ -31,11 +31,11 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = "-DPODOFO_BUILD_SHARED=ON -DPODOFO_BUILD_STATIC=OFF";
 
-  postFixup = if stdenv.isDarwin then ''
+  postFixup = stdenv.lib.optionalString stdenv.isDarwin ''
     for i in $out/bin/* ; do
       install_name_tool -change libpodofo.${version}.dylib $out/lib/libpodofo.${version}.dylib "$i"
     done
-  '' else null;
+  '';
 
   meta = {
     homepage = http://podofo.sourceforge.net;
