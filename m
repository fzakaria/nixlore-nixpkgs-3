From: "Gleb Peregud" <gleber.p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] Automagically download files from hex.pm tarball S3 repo
Date: Sat, 12 Dec 2015 13:16:14 +0000
Message-ID: <11651.patch.6dcbe059e15c@nixpkgs.nixlore.dev>
In-Reply-To: <11651@nixpkgs.nixlore.dev>
References: <11651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11651/commits/6dcbe059e15c7d17da9f57e67c9fddc74b836230
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/erlang-modules/build-hex.nix  | 18 ++++++------------
 .../erlang-modules/hex/goldrush.nix            |  6 +-----
 pkgs/development/erlang-modules/hex/lager.nix  |  8 ++------
 3 files changed, 9 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/erlang-modules/build-hex.nix b/pkgs/development/erlang-modules/build-hex.nix
index 03edaaf481cb..f7fc4d8836d1 100644
--- a/pkgs/development/erlang-modules/build-hex.nix
+++ b/pkgs/development/erlang-modules/build-hex.nix
@@ -1,6 +1,6 @@
-{ stdenv, erlang, rebar3, openssl, libyaml }:
+{ stdenv, erlang, rebar3, openssl, libyaml, fetchurl }:
 
-{ name, version
+{ name, version, sha256
 , buildInputs ? [], erlangDeps ? []
 , postPatch ? ""
 , ... }@attrs:
@@ -20,12 +20,10 @@ stdenv.mkDerivation (attrs // {
     ${postPatch}
   '';
 
-  # unpackCmd = "(mkdir cron && cd cron && sh $curSrc)";
   unpackCmd = ''
     tar -xf $curSrc contents.tar.gz
     mkdir contents
     tar -C contents -xzf contents.tar.gz
-    # rm -rf CHECKSUM contents.tar.gz metadata.config VERSION
   '';
 
   configurePhase = let
@@ -41,9 +39,6 @@ stdenv.mkDerivation (attrs // {
       ln -s "${dep}" "_build/default/lib/${dep.packageName}"
       stopNest
     '') recursiveDeps}
-    ls -laR
-    cat rebar.config || true
-    cat rebar.lock || true
     runHook postConfigure
   '';
 
@@ -55,7 +50,6 @@ stdenv.mkDerivation (attrs // {
   '';
 
   installPhase = ''
-    ls -laR
     runHook preInstall
     mkdir "$out"
     for reldir in src ebin priv include; do
@@ -67,10 +61,10 @@ stdenv.mkDerivation (attrs // {
     runHook postInstall
   '';
 
-  # src = fetchurl {
-  #   url = "https://s3.amazonaws.com/s3.hex.pm/tarballs/${name}-${version}.tar";
-  #   sha256 = "1zjgbarclhh10cpgvfxikn9p2ay63rajq96q1sbz9r9w6v6p8jm9";
-  # };
+  src = fetchurl {
+    url = "https://s3.amazonaws.com/s3.hex.pm/tarballs/${name}-${version}.tar";
+    sha256 = sha256;
+  };
 
   passthru = {
     packageName = name;
diff --git a/pkgs/development/erlang-modules/hex/goldrush.nix b/pkgs/development/erlang-modules/hex/goldrush.nix
index ff4c5892ee97..ddff7f6cc56d 100644
--- a/pkgs/development/erlang-modules/hex/goldrush.nix
+++ b/pkgs/development/erlang-modules/hex/goldrush.nix
@@ -3,9 +3,5 @@
 buildHex {
   name = "goldrush";
   version = "0.1.7";
-  src = fetchurl {
-    url = "https://s3.amazonaws.com/s3.hex.pm/tarballs/goldrush-0.1.7.tar";
-    sha256 = "1zjgbarclhh10cpgvfxikn9p2ay63rajq96q1sbz9r9w6v6p8jm9";
-  };
-
+  sha256 = "1zjgbarclhh10cpgvfxikn9p2ay63rajq96q1sbz9r9w6v6p8jm9";
 }
diff --git a/pkgs/development/erlang-modules/hex/lager.nix b/pkgs/development/erlang-modules/hex/lager.nix
index c46c759b948f..acfefd5757c0 100644
--- a/pkgs/development/erlang-modules/hex/lager.nix
+++ b/pkgs/development/erlang-modules/hex/lager.nix
@@ -1,12 +1,8 @@
-{ buildHex, fetchurl, goldrush }:
+{ buildHex, goldrush }:
 
 buildHex {
   name = "lager";
   version = "3.0.2";
-  src = fetchurl {
-    url = "https://s3.amazonaws.com/s3.hex.pm/tarballs/lager-3.0.2.tar";
-    sha256 = "0051zj6wfmmvxjn9q0nw8wic13nhbrkyy50cg1lcpdh17qiknzsj";
-  };
-
+  sha256 = "0051zj6wfmmvxjn9q0nw8wic13nhbrkyy50cg1lcpdh17qiknzsj";
   erlangDeps = [ goldrush ];
 }
