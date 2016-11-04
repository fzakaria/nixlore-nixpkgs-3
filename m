From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] Remove iksemel
Date: Fri, 04 Nov 2016 02:11:50 +0000
Message-ID: <20142.patch.82bdd012447d@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/82bdd012447dedf661bf36c006e429da0adfbce1
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sources no longer exist
---
 .../development/libraries/iksemel/default.nix | 24 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 26 deletions(-)
 delete mode 100644 pkgs/development/libraries/iksemel/default.nix

diff --git a/pkgs/development/libraries/iksemel/default.nix b/pkgs/development/libraries/iksemel/default.nix
deleted file mode 100644
index 7e8061ee8bb1..000000000000
--- a/pkgs/development/libraries/iksemel/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, gnutls, zlib }:
-
-stdenv.mkDerivation rec {
-  name = "iksemel-${version}";
-  version = "1.4";
-
-  src = fetchurl {
-    url = "https://iksemel.googlecode.com/files/${name}.tar.gz";
-    sha1 = "722910b99ce794fd3f6f0e5f33fa804732cf46db";
-  };
-
-  preConfigure = ''
-    sed -i -e '/if.*gnutls_check_version/,/return 1;/c return 0;' configure
-    export LIBGNUTLS_CONFIG="${pkgconfig}/bin/pkg-config gnutls"
-  '';
-
-  buildInputs = [ pkgconfig gnutls zlib ];
-
-  meta = {
-    homepage = "https://code.google.com/p/iksemel/";
-    license = stdenv.lib.licenses.lgpl21Plus;
-    description = "Fast and portable XML parser and Jabber protocol library";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb784fa0bc71..485efed5a517 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7353,8 +7353,6 @@ in
 
   id3lib = callPackage ../development/libraries/id3lib { };
 
-  iksemel = callPackage ../development/libraries/iksemel { };
-
   ilbc = callPackage ../development/libraries/ilbc { };
 
   ilixi = callPackage ../development/libraries/ilixi { };
