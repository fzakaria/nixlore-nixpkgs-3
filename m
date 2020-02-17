From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] firefox: prepare for 73.0
Date: Mon, 17 Feb 2020 01:37:05 +0000
Message-ID: <80327.patch.dfa2bb079ab6@nixpkgs.nixlore.dev>
In-Reply-To: <80327@nixpkgs.nixlore.dev>
References: <80327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80327/commits/dfa2bb079ab692f5c0f8b9d9d6755e3f4519a764
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 187d6912a8363daaed052387a062637368305901)
---
 .../networking/browsers/firefox/common.nix     | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index ba9a8e524039..560b01d1b524 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -14,9 +14,12 @@
 , rust-cbindgen, nodejs, nasm, fetchpatch
 
 # backports of newer libraries for stable firefox >= 70
-, nss_3_48
+, nss_3_49_2
 , sqlite_3_30_1
 , nspr_4_24
+, rustc_1_41
+, cargo_1_41
+, rust-cbindgen_0_1_13
 
 , debugBuild ? false
 
@@ -117,15 +120,14 @@ let
       sha256 = "1zg56v3lc346fkzcjjx21vjip2s9hb2xw4pvza1dsfdnhsnzppfp";
     })
   ]
-  ++ lib.optional (lib.versionAtLeast ffversion "71") (fetchpatch {
-    url = "https://phabricator.services.mozilla.com/D56873?download=true";
-    sha256 = "183949phd2n27nhiq85a04j4fjn0jxmldic6wcjrczsd8g2rrr5k";
-  })
   ++ patches;
 
-  nss_pkg = if lib.versionAtLeast ffversion "71" then nss_3_48 else nss;
+  nss_pkg = if lib.versionAtLeast ffversion "71" then nss_3_49_2 else nss;
   nspr_pkg = if lib.versionAtLeast ffversion "71" then nspr_4_24 else nspr;
   sqlite_pkg = if lib.versionAtLeast ffversion "70" then sqlite_3_30_1 else sqlite;
+  rustc_pkg = if lib.versionAtLeast ffversion "73" then rustc_1_41 else rustc;
+  cargo_pkg = if lib.versionAtLeast ffversion "73" then cargo_1_41 else cargo;
+  cbindgen_pkg = if lib.versionAtLeast ffversion "73" then rust-cbindgen_0_1_13 else rust-cbindgen;
 
 in
 
@@ -185,11 +187,11 @@ stdenv.mkDerivation (rec {
   '';
 
   nativeBuildInputs =
-    [ autoconf213 which gnused pkgconfig perl python2 cargo rustc ]
+    [ autoconf213 which gnused pkgconfig perl python2 cargo_pkg rustc_pkg ]
     ++ lib.optional gtk3Support wrapGAppsHook
     ++ lib.optionals stdenv.isDarwin [ xcbuild rsync ]
     ++ lib.optional  (lib.versionAtLeast ffversion "61.0") [ python3 ]
-    ++ lib.optionals (lib.versionAtLeast ffversion "63.0") [ rust-cbindgen nodejs ]
+    ++ lib.optionals (lib.versionAtLeast ffversion "63.0") [ cbindgen_pkg nodejs ]
     ++ lib.optionals (lib.versionAtLeast ffversion "67.0") [ llvmPackages.llvm ] # llvm-objdump is required in version >=67.0
     ++ extraNativeBuildInputs;
 
