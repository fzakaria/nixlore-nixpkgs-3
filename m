From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/39] gcab: 0.6 -> 0.7
Date: Thu, 29 Sep 2016 14:52:47 +0000
Message-ID: <19081.patch.ed889ba8aeb3@nixpkgs.nixlore.dev>
In-Reply-To: <19081@nixpkgs.nixlore.dev>
References: <19081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19081/commits/ed889ba8aeb36c94f870b364558873d2f12e1b1c
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gcab/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gcab/default.nix b/pkgs/development/libraries/gcab/default.nix
index 5a8b1f2fcbc5..11308a93337e 100644
--- a/pkgs/development/libraries/gcab/default.nix
+++ b/pkgs/development/libraries/gcab/default.nix
@@ -1,11 +1,12 @@
 { stdenv, fetchurl, intltool, gobjectIntrospection, pkgconfig }:
 
 stdenv.mkDerivation rec {
-  name = "gcab-0.6";
+  name = "gcab-${version}";
+  version = "0.7";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gcab/0.6/${name}.tar.xz";
-    sha256 = "a0443b904bfa7227b5155bfcdf9ea9256b6e26930b8febe1c41f972f6f1334bb";
+    url = "mirror://gnome/sources/gcab/${version}/${name}.tar.xz";
+    sha256 = "1vxdsiky3492zlyrym02sdwf09y19rl2z5h5iin7qm0wizw5wvm1";
   };
 
   buildInputs = [ intltool gobjectIntrospection pkgconfig ];
