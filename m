From: "Eduard Bachmakov" <e.bachmakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mesa: 10.3.1 -> 10.3.6
Date: Mon, 16 Feb 2015 16:29:25 +0000
Message-ID: <6367.patch.a3c23018df02@nixpkgs.nixlore.dev>
In-Reply-To: <6367@nixpkgs.nixlore.dev>
References: <6367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6367/commits/a3c23018df020edb46c04446614fa9a5143fe188
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doCheck still broken.
---
 pkgs/development/libraries/mesa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index f10df8d9e4ba..bf1a3edd4995 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -24,7 +24,7 @@ else
 */
 
 let
-  version = "10.3.1";
+  version = "10.3.6";
   # this is the default search path for DRI drivers
   driverLink = "/run/opengl-driver" + stdenv.lib.optionalString stdenv.isi686 "-32";
 in
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
       "https://launchpad.net/mesa/trunk/${version}/+download/MesaLib-${version}.tar.bz2"
       "ftp://ftp.freedesktop.org/pub/mesa/${version}/MesaLib-${version}.tar.bz2"
     ];
-    sha256 = "b081d077d717e5d56f2d59677490856052c41573e50378ff86d6c72456714add";
+    sha256 = "0asph06ljx24sf2hv77w6n46zx6cc5fakhrnkigziyw8cwy6fhwd";
   };
 
   prePatch = "patchShebangs .";
