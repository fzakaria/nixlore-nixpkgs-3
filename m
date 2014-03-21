From: "Jacob Hinkle" <jacob.hinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update default.nix to use ncurses and patch hardcoded paths
Date: Fri, 21 Mar 2014 20:35:56 +0000
Message-ID: <1996.patch.715b90f784ca@nixpkgs.nixlore.dev>
In-Reply-To: <1996@nixpkgs.nixlore.dev>
References: <1996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1996/commits/715b90f784ca6e753bd78116dffddaf7a5a6b326
X-GitHub-Login: jacobhinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/newsreaders/slrn/default.nix       | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/newsreaders/slrn/default.nix b/pkgs/applications/networking/newsreaders/slrn/default.nix
index 3a4a7d65c848..e079e9d9a9f9 100644
--- a/pkgs/applications/networking/newsreaders/slrn/default.nix
+++ b/pkgs/applications/networking/newsreaders/slrn/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, pkgs
-, slang
+{ stdenv, fetchurl, pkgs,
+slang, ncurses
 }:
 
 let version = "1.0.1"; in
@@ -12,7 +12,16 @@ stdenv.mkDerivation {
     sha256 = "1rmaprfwvshzkv0c5vi43839cz3laqjpl306b9z0ghwyjdha1d06";
   };
 
-  nativeBuildInputs = [ slang ];
+  preConfigure = ''
+    sed -i -e "s|-ltermcap|-lncurses|" configure
+    sed -i autoconf/Makefile.in src/Makefile.in \
+      -e "s|/bin/cp|cp|"  \
+      -e "s|/bin/rm|rm|"
+  '';
+
+  configureFlags = "--with-slang=${slang}";
+
+  buildInputs = [ slang ncurses ];
 
   meta = {
     description = "The slrn (S-Lang read news) newsreader";
