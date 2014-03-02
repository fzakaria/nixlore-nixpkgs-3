From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ktap: don't use FFI by default
Date: Sun, 02 Mar 2014 12:19:24 +0000
Message-ID: <1867.patch.812d17f177e3@nixpkgs.nixlore.dev>
In-Reply-To: <1867@nixpkgs.nixlore.dev>
References: <1867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1867/commits/812d17f177e3013e9088b716c45866ce4d32d967
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not yet supported on i386 - instead, make it optional and
controlled by a `useFFI` attribute.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/os-specific/linux/ktap/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/ktap/default.nix b/pkgs/os-specific/linux/ktap/default.nix
index 7a54f0aeebef..542096733595 100644
--- a/pkgs/os-specific/linux/ktap/default.nix
+++ b/pkgs/os-specific/linux/ktap/default.nix
@@ -1,5 +1,8 @@
-{ stdenv, fetchgit, kernel }:
+{ stdenv, fetchgit, kernel, useFFI ? false }:
 
+let
+  ffiArgs = stdenv.lib.optionalString useFFI "FFI=1";
+in
 stdenv.mkDerivation rec {
   name = "ktap-${version}";
   version = "0.5-e7a38ef0";
@@ -10,7 +13,7 @@ stdenv.mkDerivation rec {
   };
 
   buildPhase = ''
-    make FFI=1 KERNEL_SRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build
+    make ${ffiArgs} KERNEL_SRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build
   '';
 
   installPhase = ''
