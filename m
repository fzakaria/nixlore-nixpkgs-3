From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbitmq_server: Don't use getconf optimization on non-Linux systems
Date: Fri, 18 May 2018 19:41:27 +0000
Message-ID: <40738.patch.eb384047b2b7@nixpkgs.nixlore.dev>
In-Reply-To: <40738@nixpkgs.nixlore.dev>
References: <40738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40738/commits/eb384047b2b7066062af926fe782ee36351b9110
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it impossible to build rabbitmq_server on Darwin, for example.
---
 pkgs/servers/amqp/rabbitmq-server/default.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
index 3d4a8902c918..668c89f26a23 100644
--- a/pkgs/servers/amqp/rabbitmq-server/default.nix
+++ b/pkgs/servers/amqp/rabbitmq-server/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, runCommand
+{ stdenv, fetchurl, runCommand, getconf
 , erlang, python, libxml2, libxslt, xmlto
 , docbook_xml_dtd_45, docbook_xsl, zip, unzip, rsync
 
@@ -6,10 +6,14 @@
 }:
 
 let
-  # we only need that one glibc binary (28k instead of 2.7M)
-  getconf = runCommand "getconf" {} ''
-    install -D ${stdenv.lib.getBin stdenv.cc.libc}/bin/getconf $out/bin/getconf
-  '';
+  # we only need that one glibc binary (28k instead of 2.7M). However, on
+  # non-Linux systems this may not work.
+  getconfSmall =
+    if stdenv.isLinux
+    then runCommand "getconf" {} ''
+      install -D ${stdenv.lib.getBin stdenv.cc.libc}/bin/getconf $out/bin/getconf
+    ''
+    else getconf;
 
 in stdenv.mkDerivation rec {
   name = "rabbitmq-server-${version}";
@@ -29,7 +33,7 @@ in stdenv.mkDerivation rec {
   postPatch = with stdenv.lib; ''
     # patch the path to getconf
     substituteInPlace deps/rabbit_common/src/vm_memory_monitor.erl \
-      --replace "getconf PAGESIZE" "${getconf}/bin/getconf PAGESIZE"
+      --replace "getconf PAGESIZE" "${getconfSmall}/bin/getconf PAGESIZE"
   '';
 
   preBuild = ''
@@ -59,7 +63,7 @@ in stdenv.mkDerivation rec {
     # patched into a source file above;
     # needs to be explicitely passed to not be stripped by fixup
     mkdir -p $out/nix-support
-    echo "${getconf}" > $out/nix-support/dont-strip-getconf
+    echo "${getconfSmall}" > $out/nix-support/dont-strip-getconf
 
     '';
 
