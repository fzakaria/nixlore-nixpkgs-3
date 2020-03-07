From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] orangefs: add patches for glibc-2.30
Date: Sat, 07 Mar 2020 15:00:46 +0000
Message-ID: <81980.patch.39cbdf8bcbbe@nixpkgs.nixlore.dev>
In-Reply-To: <81980@nixpkgs.nixlore.dev>
References: <81980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81980/commits/39cbdf8bcbbec3a72cab1f6b1b5b848708106549
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/orangefs/default.nix | 22 ++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/orangefs/default.nix b/pkgs/tools/filesystems/orangefs/default.nix
index e5681ff7274e..f6b2948a2023 100644
--- a/pkgs/tools/filesystems/orangefs/default.nix
+++ b/pkgs/tools/filesystems/orangefs/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, bison, flex, autoreconfHook
-, openssl, db, attr, perl, tcsh
+, openssl, db, attr, perl, tcsh, fetchpatch
 , enableLmdb ? false
 } :
 
@@ -12,6 +12,26 @@ stdenv.mkDerivation rec {
     sha256 = "15669f5rcvn44wkas0mld0qmyclrmhbrw4bbbp66sw3a12vgn4sm";
   };
 
+  patches = let
+    urlBase = "https://github.com/waltligon/orangefs/commit/";
+  in [
+    (fetchpatch {
+      name = "glib-2.28-1";
+      url = "${urlBase}560f1e624687781d92561507295d1e7833187fc4.patch";
+      sha256 = "0bp4znzrzhfwfwpkpffacxdg0511wxv5zff7754k94r467rq9nx5";
+    })
+    (fetchpatch {
+      name = "glib-2.28-2";
+      url = "${urlBase}63ba2f50483339c195d1def845befe6adab16f35.patch";
+      sha256 = "0239blp0yzsc02cjrnsyllz48wkqcc22g4h48rff08wadi56cfnc";
+    })
+    (fetchpatch {
+      name = "glib-2.30";
+      url = "${urlBase}ce93eeeeb26ba555f1cc6f8d48f7dd4ccecc5851.patch";
+      sha256 = "15hff3nb9sp85k243k4ij5jhk6hpb63nq8ipil6fn76k41hv4ciz";
+    })
+  ];
+
   nativeBuildInputs = [ bison flex perl autoreconfHook ];
   buildInputs = [ openssl db attr tcsh ];
 
