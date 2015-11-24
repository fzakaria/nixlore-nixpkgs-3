From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/43] libfixposix: reimplement using mkDerivation
Date: Tue, 24 Nov 2015 14:07:15 +0000
Message-ID: <11248.patch.f4c9d2f64e8d@nixpkgs.nixlore.dev>
In-Reply-To: <11248@nixpkgs.nixlore.dev>
References: <11248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11248/commits/f4c9d2f64e8d8fbd42a131d0adeec8af1f5fdbe1
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libfixposix/default.nix         | 57 +++++--------------
 1 file changed, 14 insertions(+), 43 deletions(-)

diff --git a/pkgs/development/libraries/libfixposix/default.nix b/pkgs/development/libraries/libfixposix/default.nix
index 078a2ab0733a..fbb7a709201b 100644
--- a/pkgs/development/libraries/libfixposix/default.nix
+++ b/pkgs/development/libraries/libfixposix/default.nix
@@ -1,57 +1,28 @@
-x@{builderDefsPackage
-  , fetchgit
-  , autoconf, automake, libtool
-  , ...}:
-builderDefsPackage
-(a :  
-let 
-  helperArgNames = ["stdenv" "fetchurl" "builderDefsPackage"] ++ 
-    ["fetchgit"];
+{ stdenv, fetchurl, fetchgit, autoreconfHook, libtool }:
 
-  buildInputs = map (n: builtins.getAttr n x)
-    (builtins.attrNames (builtins.removeAttrs x helperArgNames));
-  sourceInfo = rec {
-    method="fetchgit";
-    baseName="libfixposix"; 
-    url="https://github.com/sionescu/libfixposix";
-    rev="30b75609d858588ea00b427015940351896867e9";
-    version="git-${rev}";
-    name="${baseName}-${version}";
-    hash="44553c90d67f839cdd57d14d37d9faa25b1b766f607408896137f3013c1c9424";
-  };
-in
-rec {
-  srcDrv = a.fetchgit {
-    url = sourceInfo.url;
-    rev = sourceInfo.rev;
-    sha256 = sourceInfo.hash;
-  };
-
-  src = srcDrv +"/";
+stdenv.mkDerivation rec {
+  name="libfixposix-${version}";
+  version="git-${src.rev}";
 
-  inherit (sourceInfo) name version;
-  inherit buildInputs;
+  src = fetchgit {
+    url = "https://github.com/sionescu/libfixposix";
+    rev = "30b75609d858588ea00b427015940351896867e9";
+    sha256 = "44553c90d67f839cdd57d14d37d9faa25b1b766f607408896137f3013c1c9424";
+  };
 
-  /* doConfigure should be removed if not needed */
-  phaseNames = ["doAutoreconf" "doConfigure" "doMakeInstall"];
+  buildInputs = [ autoreconfHook libtool ];
 
-  doAutoreconf = a.fullDepEntry (''
-    autoreconf -i
-  '') ["doUnpack" "addInputs"];
-      
-  meta = {
+  meta = with stdenv.lib; {
     description = "A set of workarounds for places in POSIX that get implemented differently";
-    maintainers = with a.lib.maintainers;
+    maintainers = with maintainers;
     [
       raskin
     ];
-    platforms = with a.lib.platforms;
-      linux;
+    platforms = platforms.linux;
   };
   passthru = {
     updateInfo = {
       downloadPage = "http://gitorious.org/libfixposix/libfixposix";
     };
   };
-}) x
-
+}
