From: =?utf-8?q?=E5=AE=8B=E6=96=87=E6=AD=A6?= <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openra: set version to release-20131223
Date: Tue, 25 Mar 2014 11:53:06 +0000
Message-ID: <2030.patch.f24c497d71a2@nixpkgs.nixlore.dev>
In-Reply-To: <2030@nixpkgs.nixlore.dev>
References: <2030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2030/commits/f24c497d71a234cc79804257a072b63a8ef4f957
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openra/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/openra/default.nix b/pkgs/games/openra/default.nix
index 7901094c0370..c3061528f00b 100644
--- a/pkgs/games/openra/default.nix
+++ b/pkgs/games/openra/default.nix
@@ -25,7 +25,14 @@ in stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ mono makeWrapper ];
 
-  preConfigure = ''makeFlags="prefix=$out"'';
+  patchPhase = ''
+    sed -i 's/^VERSION.*/VERSION = release-${version}/g' Makefile
+  '';
+
+  preConfigure = ''
+    makeFlags="prefix=$out"
+    make version
+  '';
 
   postInstall = with stdenv.lib; let
     runtime = makeLibraryPath (
