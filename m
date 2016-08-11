From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] varnish: Fix compile-time state dir.
Date: Thu, 11 Aug 2016 00:04:53 +0000
Message-ID: <17654.patch.3eeda4e82a50@nixpkgs.nixlore.dev>
In-Reply-To: <17654@nixpkgs.nixlore.dev>
References: <17654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17654/commits/3eeda4e82a504f81e2189e6a4353d478d65fcec0
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables other tools like varnishstat.
---
 pkgs/servers/varnish/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index fb3331768014..d042b4405a4e 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -1,7 +1,10 @@
 { stdenv, fetchurl, pcre, libxslt, groff, ncurses, pkgconfig, readline, python
 , pythonPackages }:
-
-stdenv.mkDerivation rec {
+let
+  # This flag needs to be set during configure *and* build. It's mixed into
+  # another statedir compile-time constant.
+  flags = "localstatedir=/var/spool";
+in stdenv.mkDerivation rec {
   version = "4.0.3";
   name = "varnish-${version}";
 
@@ -13,7 +16,13 @@ stdenv.mkDerivation rec {
   buildInputs = [ pcre libxslt groff ncurses pkgconfig readline python
     pythonPackages.docutils];
 
-  buildFlags = "localstatedir=/var/spool";
+  # Comment out a rule which attempts to write to /var.
+  postPatch = ''
+    substituteInPlace Makefile.in --replace '$(install_sh)' 'true #'
+  '';
+
+  configureFlags = flags;
+  buildFlags = flags;
 
   meta = {
     description = "Web application accelerator also known as a caching HTTP reverse proxy";
