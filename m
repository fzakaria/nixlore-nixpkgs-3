From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] mendeley: add missing liborc
Date: Fri, 07 Oct 2016 08:54:02 +0000
Message-ID: <19319.patch.78277bf67eb7@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/78277bf67eb70c7c3faafb78774c63ca7d8ff572
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/mendeley/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/mendeley/default.nix b/pkgs/applications/office/mendeley/default.nix
index 9192ed0a3015..7ccf66c055ed 100644
--- a/pkgs/applications/office/mendeley/default.nix
+++ b/pkgs/applications/office/mendeley/default.nix
@@ -1,5 +1,5 @@
 { fetchurl, stdenv, dpkg, makeWrapper, which
-,gcc, xorg, qt4, zlib
+,gcc, liborc, xorg, qt4, zlib
 , ...}:
 
 assert stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux";
@@ -23,6 +23,7 @@ let
 
   deps = [
     gcc.cc
+    liborc
     qt4
     xorg.libX11
     zlib
