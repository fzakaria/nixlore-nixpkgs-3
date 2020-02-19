From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lbzip2: 2.5 -> 2.5+git20180127
Date: Wed, 19 Feb 2020 19:45:00 +0000
Message-ID: <80560.patch.f3ad0d0f4985@nixpkgs.nixlore.dev>
In-Reply-To: <80560@nixpkgs.nixlore.dev>
References: <80560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80560/commits/f3ad0d0f4985b388646909943c543acd4fa8c5b0
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gnulib-tool invocation in build-aux/autogen.sh needs to be
substituteInPlace'd because it tries to copy files from /nix/store
including the permissions and then tries to modify them which fails due
to lacking write bit.
---
 pkgs/tools/compression/lbzip2/default.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/compression/lbzip2/default.nix b/pkgs/tools/compression/lbzip2/default.nix
index 7e9cc055abf5..0a54c0061e03 100644
--- a/pkgs/tools/compression/lbzip2/default.nix
+++ b/pkgs/tools/compression/lbzip2/default.nix
@@ -1,13 +1,23 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchFromGitHub, perl, gnulib, autoconf, automake }:
 
 stdenv.mkDerivation rec {
-  name = "lbzip2-2.5";
+  pname = "lbzip2";
+  version = "2.5+git20180127";
 
-  src = fetchurl {
-    url = "http://archive.lbzip2.org/${name}.tar.gz";
-    sha256 = "1sahaqc5bw4i0iyri05syfza4ncf5cml89an033fspn97klmxis6";
+  src = fetchFromGitHub {
+    owner = "kjn";
+    repo = "lbzip2";
+    rev = "b6dc48a7b9bfe6b340ed1f6d72133608ad57144b";
+    sha256 = "140xp00dmjsr6c3dwb4dwf0pzlgf159igri321inbinsjiclkngy";
   };
 
+  preConfigure = ''
+    substituteInPlace build-aux/autogen.sh --replace gnulib-tool 'gnulib-tool --symlink --more-symlink'
+    build-aux/autogen.sh
+  '';
+
+  nativeBuildInputs = [ perl gnulib autoconf automake ];
+
   meta = with stdenv.lib; {
     homepage = "https://github.com/kjn/lbzip2"; # Formerly http://lbzip2.org/
     description = "Parallel bzip2 compression utility";
