From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] djvulibre: fix version
Date: Wed, 16 Dec 2026 11:04:56 +0000
Message-ID: <603150.patch.c8a52c9c7300@nixpkgs.nixlore.dev>
In-Reply-To: <603150@nixpkgs.nixlore.dev>
References: <603150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603150/commits/c8a52c9c7300bbe5d9f3ca989512c2da798c887d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dj/djvulibre/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/dj/djvulibre/package.nix b/pkgs/by-name/dj/djvulibre/package.nix
index 75ecc8e3130d..ca015cbb497b 100644
--- a/pkgs/by-name/dj/djvulibre/package.nix
+++ b/pkgs/by-name/dj/djvulibre/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  autoreconfHook,
   libjpeg,
   libtiff,
   librsvg,
@@ -26,8 +27,17 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  postPatch = ''
+    # As in https://sourceforge.net/p/djvu/djvulibre-git/ci/af7431e5b024cc24eb04f8609c271ae68542fd5e/
+    substituteInPlace configure.ac \
+      --replace-fail 'm4_define([v_mic], [29])' 'm4_define([v_mic], [30])'
+    substituteInPlace djvulibre.spec \
+      --replace-fail '%define version 3.5.29' '%define version 3.5.30'
+  '';
+
   strictDeps = true;
   nativeBuildInputs = [
+    autoreconfHook # because we modify configure.ac
     librsvg
   ];
 
