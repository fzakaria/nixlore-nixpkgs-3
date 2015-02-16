From: "Eduard Bachmakov" <e.bachmakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mesa: 10.4.2 -> 10.4.4
Date: Mon, 16 Feb 2015 16:29:28 +0000
Message-ID: <6367.patch.f9aa2f8272ab@nixpkgs.nixlore.dev>
In-Reply-To: <6367@nixpkgs.nixlore.dev>
References: <6367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6367/commits/f9aa2f8272abe784ebbbaa98fe1a8f2ba3485540
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* doCheck still broken
---
 pkgs/development/libraries/mesa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index edbe82c94e32..74daf6a1eabe 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -23,7 +23,7 @@ else
 */
 
 let
-  version = "10.4.2";
+  version = "10.4.4";
   # this is the default search path for DRI drivers
   driverLink = "/run/opengl-driver" + stdenv.lib.optionalString stdenv.isi686 "-32";
 in
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
       "https://launchpad.net/mesa/trunk/${version}/+download/MesaLib-${version}.tar.bz2"
       "ftp://ftp.freedesktop.org/pub/mesa/${version}/MesaLib-${version}.tar.bz2"
     ];
-    sha256 = "08a119937d9f2aa2f66dd5de97baffc2a6e675f549e40e699a31f5485d15327f";
+    sha256 = "f18a967e9c4d80e054b2fdff8c130ce6e6d1f8eecfc42c9f354f8628d8b4df1c";
   };
 
   prePatch = "patchShebangs .";
