From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] dbench: expression clean-up
Date: Sat, 31 Oct 2015 13:01:22 +0000
Message-ID: <10748.patch.6e6d20f392fb@nixpkgs.nixlore.dev>
In-Reply-To: <10748@nixpkgs.nixlore.dev>
References: <10748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10748/commits/6e6d20f392fbab0eef19696a600aef79891ff448
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whitespace, ordering, add meta attributes.

(cherry picked from commit dc0627864152705866febecba1a5351fa186db51)
---
 .../development/tools/misc/dbench/default.nix | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/misc/dbench/default.nix b/pkgs/development/tools/misc/dbench/default.nix
index de368aa0d912..ce3511f0f7ed 100644
--- a/pkgs/development/tools/misc/dbench/default.nix
+++ b/pkgs/development/tools/misc/dbench/default.nix
@@ -1,22 +1,29 @@
-{stdenv, fetchgit, autoconf, popt, zlib}: 
+{ stdenv, fetchgit, autoconf, popt, zlib }:
 
 stdenv.mkDerivation rec {
   name = "dbench-2013-01-01";
 
-  buildInputs = [autoconf popt zlib];
-
-  preConfigure = ''
-    ./autogen.sh
-  '';
-
   src = fetchgit {
     url = git://git.samba.org/sahlberg/dbench.git;
     rev = "65b19870ed8d25bff14cafa1c30beb33f1fb6597";
     sha256 = "0hzn7xr58y7f01hp02d0ciy2n5awskypfbdc56ff1vkr1b12i2p9";
   };
 
+  buildInputs = [ autoconf popt zlib ];
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
   postInstall = ''
     cp -R loadfiles/* $out/share
   '';
 
+  meta = with stdenv.lib; {
+    description = "Filesystem benchmark tool based on load patterns";
+    homepage = https://dbench.samba.org/;
+    license = licenses.gpl3;
+    platforms = platforms.all;
+    maintainers = [ maintainers.bjornfor ];
+  };
 }
