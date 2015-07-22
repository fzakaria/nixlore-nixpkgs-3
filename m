From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: update logstash to 1.5
Date: Wed, 22 Jul 2015 00:52:15 +0000
Message-ID: <8936.patch.0b8ea23133f4@nixpkgs.nixlore.dev>
In-Reply-To: <8936@nixpkgs.nixlore.dev>
References: <8936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8936/commits/0b8ea23133f450b5f9aec743091afb74ccca9be2
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/logstash.nix |  2 +-
 nixos/tests/logstash.nix                    |  4 +--
 pkgs/tools/misc/logstash/default.nix        | 28 +++++++++++++--------
 3 files changed, 21 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/logging/logstash.nix b/nixos/modules/services/logging/logstash.nix
index 117ee1c900f5..6419d5a3418a 100644
--- a/nixos/modules/services/logging/logstash.nix
+++ b/nixos/modules/services/logging/logstash.nix
@@ -95,7 +95,7 @@ in
 
       filterConfig = mkOption {
         type = types.lines;
-        default = ''noop {}'';
+        default = "";
         description = "logstash filter configuration.";
         example = ''
           if [type] == "syslog" {
diff --git a/nixos/tests/logstash.nix b/nixos/tests/logstash.nix
index 317ea063e17c..9814d8249339 100644
--- a/nixos/tests/logstash.nix
+++ b/nixos/tests/logstash.nix
@@ -19,8 +19,8 @@ import ./make-test.nix ({ pkgs, ...} : {
                 exec { command => "echo dragons" interval => 1 type => "test" }
               '';
               filterConfig = ''
-                if [type] == "test" {
-                  grep { match => ["message", "flowers"] drop => true }
+                if [type] == "test" and [message] !~ "flowers" {
+                  drop { }
                 }
               '';
               outputConfig = ''
diff --git a/pkgs/tools/misc/logstash/default.nix b/pkgs/tools/misc/logstash/default.nix
index 7f43ccdb6258..bdc1c6d5ec32 100644
--- a/pkgs/tools/misc/logstash/default.nix
+++ b/pkgs/tools/misc/logstash/default.nix
@@ -1,12 +1,12 @@
-{ stdenv, fetchurl }:
+{ stdenv, lib, fetchurl }:
 
 stdenv.mkDerivation rec {
-  version = "1.4.2";
+  version = "1.5.3";
   name = "logstash-${version}";
 
   src = fetchurl {
     url = "https://download.elasticsearch.org/logstash/logstash/logstash-${version}.tar.gz";
-    sha256 = "0sc0bwyf96fzs5h3d7ii65v9vvpfbm7w67vk1im9djnlz0d1ggnm";
+    sha256 = "1an476k4q2shdxvhcx4fzbrcpk6isjrrvzlb6ivxfqg5fih3cg7b";
   };
 
   dontBuild    = true;
@@ -14,25 +14,33 @@ stdenv.mkDerivation rec {
   dontStrip    = true;
   dontPatchShebangs = true;
 
+      #sed -i $f '1 s@^.*$@#!'$out'/vendor/jruby/bin/jruby@g'
   installPhase = ''
     mkdir -p $out/bin
     mkdir -p $out/vendor
     mkdir -p $out/lib
-    mkdir -p $out/locales
-    mkdir -p $out/patterns
     cp -a bin $out
     cp -a vendor $out
     cp -a lib $out
-    cp -a locales $out
-    cp -a patterns $out
+    cp -a Gemfile* $out
+
+    for f in $out/vendor/bundle/jruby/*/gems/bundler-*/lib/bundler/templates/Executable{,.standalone}; do
+      chmod -x $f
+    done
+
     patchShebangs $out/bin
+    patchShebangs $out/vendor
+
+    for f in $out/vendor/bundle/jruby/*/gems/bundler-*/lib/bundler/templates/Executable{,.standalone}; do
+      chmod +x $f
+    done
   '';
 
   meta = {
     description = "Open Source, Distributed, RESTful Search Engine";
     homepage    = http://www.elasticsearch.org;
-    license     = stdenv.lib.licenses.asl20;
-    platforms   = stdenv.lib.platforms.unix;
-    maintainers = [ stdenv.lib.maintainers.wjlroe ];
+    license     = lib.licenses.asl20;
+    platforms   = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ wjlroe cstrahan ];
   };
 }
