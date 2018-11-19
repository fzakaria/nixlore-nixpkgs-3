From: "Francesco Zanini" <francesco@zanini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Add maintainer
Date: Mon, 19 Nov 2018 18:51:54 +0000
Message-ID: <50771.patch.580efed35522@nixpkgs.nixlore.dev>
In-Reply-To: <50771@nixpkgs.nixlore.dev>
References: <50771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50771/commits/580efed35522b3dc322c81088d4f0f3d2384359c
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 | 5 +++++
 pkgs/development/tools/misc/pkgconf/default.nix | 5 ++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 264f74c109ed..ea4cd3fdf835 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4853,6 +4853,11 @@
     github = "umazalakain";
     name = "Unai Zalakain";
   };
+  zaninime = {
+    email = "francesco@zanini.me";
+    github = "zaninime";
+    name = "Francesco Zanini";
+  };
   zarelit = {
     email = "david@zarel.net";
     github = "zarelit";
diff --git a/pkgs/development/tools/misc/pkgconf/default.nix b/pkgs/development/tools/misc/pkgconf/default.nix
index fb7fb7e10c61..34e08ba9ebed 100644
--- a/pkgs/development/tools/misc/pkgconf/default.nix
+++ b/pkgs/development/tools/misc/pkgconf/default.nix
@@ -1,7 +1,5 @@
 { stdenv, fetchgit, automake, autoconf, libtool }:
 
-with stdenv.lib;
-
 stdenv.mkDerivation rec {
   name = "pkgconf-1.5.4";
 
@@ -19,10 +17,11 @@ stdenv.mkDerivation rec {
     ./autogen.sh
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Package compiler and linker metadata toolkit";
     homepage = https://git.dereferenced.org/pkgconf/pkgconf;
     platforms = platforms.all;
     license = licenses.isc;
+    maintainers = with maintainers; [ zaninime ];
   };
 }
