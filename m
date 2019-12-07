From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libofx: add patch for CVE-2019-9656
Date: Sat, 07 Dec 2019 16:41:13 +0000
Message-ID: <75159.patch.b091d1d3dd47@nixpkgs.nixlore.dev>
In-Reply-To: <75159@nixpkgs.nixlore.dev>
References: <75159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75159/commits/b091d1d3dd470edd05a9502edc3ab68a73f826fc
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libofx/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libofx/default.nix b/pkgs/development/libraries/libofx/default.nix
index 6723c08f0822..b877a0ba7da0 100644
--- a/pkgs/development/libraries/libofx/default.nix
+++ b/pkgs/development/libraries/libofx/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, opensp, pkgconfig, libxml2, curl }:
+{ stdenv, fetchurl, opensp, pkgconfig, libxml2, curl, fetchpatch }:
         
 stdenv.mkDerivation rec {
   name = "libofx-0.9.14";
@@ -8,6 +8,14 @@ stdenv.mkDerivation rec {
     sha256 = "02i9zxkp66yxjpjay5dscfh53bz5vxy03zcxncpw09svl6zmf9xq";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2019-9656.patch";
+      url = "https://github.com/libofx/libofx/commit/15d0511253d7a8011ab7fa8d1e74c265d17d1b44.patch";
+      sha256 = "13lmn8izjdxsi8yvwqn635kc8qcr0cazzhz16lj4fdwwa645z2ca";
+    })
+  ];
+
   configureFlags = [ "--with-opensp-includes=${opensp}/include/OpenSP" ];
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ opensp libxml2 curl ];
