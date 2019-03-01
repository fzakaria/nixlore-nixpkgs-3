From: "hhm" <heehooman+vcs-ci@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toybox: install all binary links in one directory
Date: Fri, 01 Mar 2019 01:01:44 +0000
Message-ID: <56556.patch.84f22dd86224@nixpkgs.nixlore.dev>
In-Reply-To: <56556@nixpkgs.nixlore.dev>
References: <56556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56556/commits/84f22dd862242118ea8e75e7dbde3b30e4dddf99
X-GitHub-Login: hhm0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also...
- removes an unused parameter
- patches all shebangs, not just those in "scripts" dir
- add "which" to checkInputs for debug mode tests
---
 pkgs/tools/misc/toybox/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/toybox/default.nix b/pkgs/tools/misc/toybox/default.nix
index 5a979be249e7..98fa06bccfd6 100644
--- a/pkgs/tools/misc/toybox/default.nix
+++ b/pkgs/tools/misc/toybox/default.nix
@@ -1,5 +1,5 @@
 {
-  stdenv, lib, fetchFromGitHub, buildPackages,
+  stdenv, lib, fetchFromGitHub, which,
   enableStatic ? false,
   enableMinimal ? false,
   extraConfig ? ""
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = lib.optionals enableStatic [ stdenv.cc.libc stdenv.cc.libc.static ];
 
-  postPatch = "patchShebangs scripts";
+  postPatch = "patchShebangs .";
 
   inherit extraConfig;
   passAsFile = [ "extraConfig" ];
@@ -43,12 +43,15 @@ stdenv.mkDerivation rec {
     make oldconfig
   '';
 
-  makeFlags = [ "PREFIX=$(out)" ] ++ lib.optional enableStatic "LDFLAGS=--static";
+  makeFlags = [ "PREFIX=$(out)/bin" ] ++ lib.optional enableStatic "LDFLAGS=--static";
+
+  installTargets = "install_flat";
 
   # tests currently (as of 0.8.0) get stuck in an infinite loop...
   # ...this is fixed in latest git, so doCheck can likely be enabled for next release
   # see https://github.com/landley/toybox/commit/b928ec480cd73fd83511c0f5ca786d1b9f3167c3
   #doCheck = true;
+  checkInputs = [ which ]; # used for tests with checkFlags = [ "DEBUG=true" ];
   checkTarget = "tests";
 
   meta = with stdenv.lib; {
