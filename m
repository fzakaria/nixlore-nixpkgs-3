From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ejabberd: pin to beam28Packages
Date: Thu, 17 Dec 2026 19:11:17 +0000
Message-ID: <603892.patch.f710f1280f3b@nixpkgs.nixlore.dev>
In-Reply-To: <603892@nixpkgs.nixlore.dev>
References: <603892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603892/commits/f710f1280f3bc736ccd0dee0c228b9bc6cb658ed
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejabberd/package.nix | 42 ++++++++++++++++------------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index 6b30461bd7f6..581549d65d3c 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -20,7 +20,7 @@
   fetchFromGitHub,
   fetchgit,
   fetchNpmDeps,
-  beamPackages,
+  beam28Packages,
   nixosTests,
   withMysql ? false,
   withPgsql ? false,
@@ -42,7 +42,13 @@
 }:
 
 let
-  inherit (beamPackages) buildRebar3 fetchHex rebar3WithPlugins;
+  inherit (beam28Packages)
+    erlang
+    pc
+    buildRebar3
+    fetchHex
+    rebar3WithPlugins
+    ;
 
   ctlpath = lib.makeBinPath [
     bash
@@ -80,10 +86,10 @@ let
     builder = lib.makeOverridable buildRebar3;
 
     overrides = final: prev: {
-      cache_tab = prev.cache_tab.override { buildPlugins = [ beamPackages.pc ]; };
-      mqtree = prev.mqtree.override { buildPlugins = [ beamPackages.pc ]; };
-      stringprep = prev.stringprep.override { buildPlugins = [ beamPackages.pc ]; };
-      p1_acme = prev.p1_acme.override { buildPlugins = [ beamPackages.pc ]; };
+      cache_tab = prev.cache_tab.override { buildPlugins = [ pc ]; };
+      mqtree = prev.mqtree.override { buildPlugins = [ pc ]; };
+      stringprep = prev.stringprep.override { buildPlugins = [ pc ]; };
+      p1_acme = prev.p1_acme.override { buildPlugins = [ pc ]; };
       eimp = prev.eimp.override {
         buildInputs = [
           gd
@@ -91,40 +97,40 @@ let
           libpng
           libjpeg
         ];
-        buildPlugins = [ beamPackages.pc ];
+        buildPlugins = [ pc ];
       };
       fast_tls = prev.fast_tls.override {
         buildInputs = [ openssl ];
-        buildPlugins = [ beamPackages.pc ];
+        buildPlugins = [ pc ];
       };
       fast_xml = prev.fast_xml.override {
         buildInputs = [ expat ];
-        buildPlugins = [ beamPackages.pc ];
+        buildPlugins = [ pc ];
       };
       fast_yaml = prev.fast_yaml.override {
         buildInputs = [ libyaml ];
-        buildPlugins = [ beamPackages.pc ];
+        buildPlugins = [ pc ];
       };
       xmpp = prev.xmpp.override {
         buildPlugins = [
-          beamPackages.pc
+          pc
           provider_asn1
         ];
       };
       # Optional deps
       sqlite3 = prev.sqlite3.override {
         buildInputs = [ sqlite ];
-        buildPlugins = [ beamPackages.pc ];
+        buildPlugins = [ pc ];
       };
-      p1_mysql = prev.p1_mysql.override { buildPlugins = [ beamPackages.pc ]; };
+      p1_mysql = prev.p1_mysql.override { buildPlugins = [ pc ]; };
       epam = prev.epam.override {
         buildInputs = [ pam ];
-        buildPlugins = [ beamPackages.pc ];
+        buildPlugins = [ pc ];
       };
-      esip = prev.esip.override { buildPlugins = [ beamPackages.pc ]; };
+      esip = prev.esip.override { buildPlugins = [ pc ]; };
       ezlib = prev.ezlib.override {
         buildInputs = [ zlib ];
-        buildPlugins = [ beamPackages.pc ];
+        buildPlugins = [ pc ];
       };
     };
   };
@@ -152,7 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeWrapper
     autoreconfHook
-    beamPackages.erlang # erl, erlc and epmd
+    erlang # erl, erlc and epmd
     (rebar3WithPlugins {
       plugins = [
         provider_asn1
@@ -166,7 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    beamPackages.erlang
+    erlang
   ]
   ++ builtins.attrValues beamDeps
   ++ lib.optional withMysql allBeamDeps.p1_mysql
