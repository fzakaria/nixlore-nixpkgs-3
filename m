From: "endian0A" <matthew.deren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Metasploit - 3.3.1 to 4.12.5
Date: Wed, 15 Jun 2016 20:10:30 +0000
Message-ID: <16256.patch.b976ff3d4edd@nixpkgs.nixlore.dev>
In-Reply-To: <16256@nixpkgs.nixlore.dev>
References: <16256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16256/commits/b976ff3d4edd084eff9218e51f4131565cc1c35f
X-GitHub-Login: endian0A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes:
- Updated git repo source / ${version} now dictates release to download
- Added ${bundler} path to ensure that msf dependency checks would not fail
- Added dontBuild = true

Known Issues:
- msfupdate is horribly broken with NixOS, a fix is in progress.  This is not critical to overall functionallity.
- metasploit home has not been tagged with 'git init' for a reason.  However, when msf dependencies are checked during initalization
  you will see '.git' not found message.  This is safe to ignore since msfupdate will not work at all.
---
 pkgs/tools/security/metasploit/default.nix | 43 +++++++++++++++-------
 1 file changed, 30 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/security/metasploit/default.nix b/pkgs/tools/security/metasploit/default.nix
index 7a9dcdb8d89a..c2dca5f66883 100644
--- a/pkgs/tools/security/metasploit/default.nix
+++ b/pkgs/tools/security/metasploit/default.nix
@@ -1,33 +1,50 @@
-{ stdenv, fetchurl, makeWrapper, ruby }:
+{ stdenv, lib, git, fetchgit
+, bundlerEnv, bundler, makeWrapper, ruby
+, postgresql, libpcap, sqlite, zlib
+}:
 
 stdenv.mkDerivation rec {
   name = "metasploit-framework-${version}";
-  version = "3.3.1";
+  version = "4.12.5";
 
-  src = fetchurl {
-    url = "http://downloads.metasploit.com/data/releases/archive/framework-${version}.tar.bz2";
-    sha256 = "07clzw1zfnqjhyydsc4mza238isai58p7aygh653qxsqb9a0j7qw";
+  buildInputs = [ makeWrapper git postgresql libpcap sqlite zlib ruby bundler ];
+  dontBuild = true;
+
+  src = fetchgit {
+    rev = "refs/tags/${version}";
+    url = "https://github.com/rapid7/metasploit-framework";
+    sha256 = "1cxcy9gqnajrdb0idmyn2m5dj3fnm6z55axpd1j9ss2c4kwln08c";
   };
 
-  buildInputs = [makeWrapper];
+  configurePhase = ''
 
-  installPhase = ''
-    mkdir -p $out/share/msf
-    mkdir -p $out/bin
+    mkdir -p $out/share/metasploit
+    cp -R *  $out/share/metasploit
+    rm -f    $out/share/metasploit/Gemfile.lock
 
-    cp -r * $out/share/msf
+    export sourceRoot=$out/share/metasploit
+    export GEM_HOME=$GEM_HOME:${ruby}${ruby.gemPath}
+    export GEM_PATH=$GEM_PATH:$GEM_HOME
+  '';
+
+  installPhase = ''
+    bundler install --gemfile=$out/share/metasploit/Gemfile --path=$out
 
-    for i in $out/share/msf/msf*; do
-        makeWrapper $i $out/bin/$(basename $i) --prefix RUBYLIB : $out/share/msf/lib
+    for i in $out/share/metasploit/msf*; do
+        makeWrapper $i $out/bin/$(basename $i) \
+          --prefix "GEM_HOME" : "$GEM_HOME" \
+          --prefix "GEM_PATH" : "$GEM_PATH:${bundler}/${ruby.gemPath}"
     done
   '';
 
   postInstall = ''
-    patchShebangs $out/share/msf
+    patchShebangs $out/share/metasploit
   '';
 
   meta = {
     description = "Metasploit Framework - a collection of exploits";
     homepage = https://github.com/rapid7/metasploit-framework/wiki;
+    license = stdenv.lib.licenses.bsd3;
+    maintainers = [ stdenv.lib.maintainers.endian0a ];
   };
 }
