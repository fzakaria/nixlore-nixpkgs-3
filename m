From: "Eduard Bachmakov" <e.bachmakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] mesa: 10.3.6 -> 10.3.7
Date: Mon, 16 Feb 2015 16:29:26 +0000
Message-ID: <6367.patch.5c99a6071222@nixpkgs.nixlore.dev>
In-Reply-To: <6367@nixpkgs.nixlore.dev>
References: <6367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6367/commits/5c99a60712224940842b446ea3642105d4c602b5
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doCheck still broken.
---
 pkgs/development/libraries/mesa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index bf1a3edd4995..40d9d10d76e5 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -24,7 +24,7 @@ else
 */
 
 let
-  version = "10.3.6";
+  version = "10.3.7";
   # this is the default search path for DRI drivers
   driverLink = "/run/opengl-driver" + stdenv.lib.optionalString stdenv.isi686 "-32";
 in
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
       "https://launchpad.net/mesa/trunk/${version}/+download/MesaLib-${version}.tar.bz2"
       "ftp://ftp.freedesktop.org/pub/mesa/${version}/MesaLib-${version}.tar.bz2"
     ];
-    sha256 = "0asph06ljx24sf2hv77w6n46zx6cc5fakhrnkigziyw8cwy6fhwd";
+    sha256 = "43c6ced15e237cbb21b3082d7c0b42777c50c1f731d0d4b5efb5231063fb6a5b";
   };
 
   prePatch = "patchShebangs .";
