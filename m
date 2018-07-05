From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] treewide: move ruby gems to wrapCommand
Date: Thu, 05 Jul 2018 15:56:35 +0000
Message-ID: <43074.patch.075ed8037ffb@nixpkgs.nixlore.dev>
In-Reply-To: <43074@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074/commits/075ed8037ffb4cb4f5b8d73839aba1f43816174a
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ruby related packages that can now use wrapCommand.
---
 pkgs/applications/misc/gollum/default.nix     | 27 ++++++-------------
 .../office/ppl-address-book/default.nix       | 26 ++++--------------
 .../continuous-integration/cide/default.nix   | 25 +++++------------
 pkgs/development/tools/jsduck/default.nix     | 22 +++++----------
 .../tools/misc/watson-ruby/default.nix        | 25 ++++++-----------
 pkgs/development/tools/rhc/default.nix        | 24 +++++------------
 pkgs/development/tools/ronn/default.nix       | 22 +++++----------
 pkgs/tools/misc/pws/default.nix               | 25 +++++------------
 8 files changed, 53 insertions(+), 143 deletions(-)

diff --git a/pkgs/applications/misc/gollum/default.nix b/pkgs/applications/misc/gollum/default.nix
index 4ad32c5fd7f5..733fd2a5e6ca 100644
--- a/pkgs/applications/misc/gollum/default.nix
+++ b/pkgs/applications/misc/gollum/default.nix
@@ -1,28 +1,17 @@
-{ stdenv, bundlerEnv, ruby, makeWrapper
-, git }:
+{ wrapCommand, bundlerEnv, ruby, git, lib }:
 
-stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
+let
   pname = "gollum";
-  version = (import ./gemset.nix).gollum.version;
-
-  nativeBuildInputs = [ makeWrapper ];
-
   env = bundlerEnv {
-    name = "${name}-gems";
+    name = "${pname}-gems";
     inherit pname ruby;
     gemdir = ./.;
   };
-
-  phases = [ "installPhase" ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    makeWrapper ${env}/bin/gollum $out/bin/gollum \
-      --prefix PATH ":" ${stdenv.lib.makeBinPath [ git ]}
-  '';
-
-  meta = with stdenv.lib; {
+in wrapCommand pname {
+  inherit (env.gems.gollum) version;
+  executable = "${env}/bin/gollum";
+  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ git ]}" ];
+  meta = with lib; {
     description = "A simple, Git-powered wiki";
     homepage = https://github.com/gollum/gollum;
     license = licenses.mit;
diff --git a/pkgs/applications/office/ppl-address-book/default.nix b/pkgs/applications/office/ppl-address-book/default.nix
index f15affaa8d67..7cb8e0963fbc 100644
--- a/pkgs/applications/office/ppl-address-book/default.nix
+++ b/pkgs/applications/office/ppl-address-book/default.nix
@@ -1,30 +1,15 @@
-{ stdenv, lib, bundlerEnv, ruby, makeWrapper, which }:
+{ wrapCommand, lib, bundlerEnv, ruby, which }:
 
 let
-  pname = "ppl-address-book";
-
-  version = (import ./gemset.nix).ppl.version;
-
   env = bundlerEnv rec {
-    name = "${pname}-env-${version}";
+    name = "ppl-env";
     inherit ruby;
     gemdir = ./.;
-
     gemConfig.rugged = attrs: { buildInputs = [ which ]; };
   };
-
-in stdenv.mkDerivation {
-  name = "${pname}-${version}";
-
-  phases = [ "installPhase" ];
-
-  buildInputs = [ env makeWrapper ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    makeWrapper ${env}/bin/ppl $out/bin/ppl
-  '';
-
+in wrapCommand "ppl" {
+  inherit (env.gems.ppl) version;
+  executable = "${env}/bin/ppl";
   meta = with lib; {
     description = "Address book software for command-line users";
     homepage    = http://ppladdressbook.org/;
@@ -32,5 +17,4 @@ in stdenv.mkDerivation {
     maintainers = with maintainers; [ chris-martin ];
     platforms   = platforms.unix;
   };
-
 }
diff --git a/pkgs/development/tools/continuous-integration/cide/default.nix b/pkgs/development/tools/continuous-integration/cide/default.nix
index 932a02cf2bcf..0d530fbf41a5 100644
--- a/pkgs/development/tools/continuous-integration/cide/default.nix
+++ b/pkgs/development/tools/continuous-integration/cide/default.nix
@@ -1,25 +1,14 @@
-{ stdenv, lib, bundlerEnv, makeWrapper, docker, git, gnutar, gzip }:
-
-stdenv.mkDerivation rec {
-  name = "cide-${version}";
-  version = "0.9.0";
+{ wrapCommand, lib, bundlerEnv, makeWrapper, docker, git, gnutar, gzip }:
 
+let
   env = bundlerEnv {
-    name = "${name}-gems";
-
+    name = "cide-gems";
     gemdir = ./.;
   };
-
-  phases = ["installPhase"];
-
-  buildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    makeWrapper ${env}/bin/cide $out/bin/cide \
-      --set PATH ${stdenv.lib.makeBinPath [ docker git gnutar gzip ]}
-  '';
-
+in wrapCommand "cide" {
+  inherit (env.gems.cide) version;
+  executable = "${env}/bin/cide";
+  makeWrapperArgs = ["--set PATH ${lib.makeBinPath [ docker git gnutar gzip ]}"];
   meta = with lib; {
     description = "Isolated test runner with Docker";
     homepage    = http://zimbatm.github.io/cide/;
diff --git a/pkgs/development/tools/jsduck/default.nix b/pkgs/development/tools/jsduck/default.nix
index ef89517966d7..8e880adfa3c2 100644
--- a/pkgs/development/tools/jsduck/default.nix
+++ b/pkgs/development/tools/jsduck/default.nix
@@ -1,26 +1,16 @@
-{ stdenv, lib, bundlerEnv, makeWrapper, }:
+{ wrapCommand, lib, bundlerEnv }:
 
-stdenv.mkDerivation rec {
+let
   pname = "jsduck";
-  name = "${pname}-${version}";
-  version = "5.3.4";
-
   env = bundlerEnv {
-    name = "${pname}";
+    name = pname;
     gemfile = ./Gemfile;
     lockfile = ./Gemfile.lock;
     gemset = ./gemset.nix;
   };
-
-  phases = [ "installPhase" ];
-
-  buildInputs = [ env makeWrapper ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    makeWrapper ${env}/bin/jsduck $out/bin/jsduck
-  '';
-
+in wrapCommand pname {
+  inherit (env.gems.jsduck) version;
+  executable = "${env}/bin/jsduck";
   meta = with lib; {
     description = "Simple JavaScript Duckumentation generator.";
     homepage    = https://github.com/senchalabs/jsduck;
diff --git a/pkgs/development/tools/misc/watson-ruby/default.nix b/pkgs/development/tools/misc/watson-ruby/default.nix
index 32f94a1f2285..8a0444d76ae4 100644
--- a/pkgs/development/tools/misc/watson-ruby/default.nix
+++ b/pkgs/development/tools/misc/watson-ruby/default.nix
@@ -1,25 +1,16 @@
-{ stdenv, bundlerEnv, ruby }:
+{ wrapCommand, lib, bundlerEnv, ruby }:
 
-
-stdenv.mkDerivation rec {
-  name = "watson-ruby-${version}";
-  version = (import ./gemset.nix).watson-ruby.version;
-
-  env = bundlerEnv rec {
-    name = "watson-ruby-gems-${version}";
+let
+  env = bundlerEnv {
+    name = "watson-ruby-gems";
     inherit ruby;
     # expects Gemfile, Gemfile.lock and gemset.nix in the same directory
     gemdir = ./.;
   };
-
-  phases = [ "installPhase" ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    ln -s ${env}/bin/watson $out/bin/watson
-  '';
-
-  meta = with stdenv.lib; {
+in wrapCommand "watson" {
+  inherit (env.gems.watson-ruby) version;
+  executable = "${env}/bin/watson";
+  meta = with lib; {
     description = "An inline issue manager";
     homepage    = http://goosecode.com/watson/;
     license     = with licenses; mit;
diff --git a/pkgs/development/tools/rhc/default.nix b/pkgs/development/tools/rhc/default.nix
index 46665e8b47ec..8b2227838b2c 100644
--- a/pkgs/development/tools/rhc/default.nix
+++ b/pkgs/development/tools/rhc/default.nix
@@ -1,27 +1,15 @@
-{ lib, bundlerEnv, ruby, stdenv, makeWrapper }:
-
-stdenv.mkDerivation rec {
-  name = "rhc-1.38.7";
+{ lib, bundlerEnv, ruby, wrapCommand }:
 
+let
   env = bundlerEnv {
-    name = "rhc-1.38.7-gems";
-
+    name = "rhc-gems";
     inherit ruby;
-
     gemdir = ./.;
   };
-
-  buildInputs = [ makeWrapper ];
-
-  phases = [ "installPhase" ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    makeWrapper ${env}/bin/rhc $out/bin/rhc
-  '';
-
+in wrapCommand "rhc" {
+  inherit (env.gems.rhc) version;
+  executable = "${env}/bin/rhc";
   meta = with lib; {
-    broken = true; # requires ruby 2.2
     homepage = https://github.com/openshift/rhc;
     description = "OpenShift client tools";
     license = licenses.asl20;
diff --git a/pkgs/development/tools/ronn/default.nix b/pkgs/development/tools/ronn/default.nix
index 5f20e89d4083..8dd4911925f7 100644
--- a/pkgs/development/tools/ronn/default.nix
+++ b/pkgs/development/tools/ronn/default.nix
@@ -1,24 +1,14 @@
-{ stdenv, lib, bundlerEnv, makeWrapper, groff }:
-
-stdenv.mkDerivation rec {
-  name = "ronn-${version}";
-  version = env.gems.ronn.version;
+{ wrapCommand, lib, bundlerEnv, makeWrapper, groff }:
 
+let
   env = bundlerEnv rec {
     name = "ronn-gems";
     gemdir = ./.;
   };
-
-  phases = ["installPhase"];
-
-  buildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    makeWrapper ${env}/bin/ronn $out/bin/ronn \
-      --set PATH ${groff}/bin
-  '';
-
+in wrapCommand "ronn" {
+  version = env.gems.ronn.version;
+  executable = "${env}/bin/ronn";
+  makeWrapperArgs = ["--set PATH ${groff}/bin"];
   meta = with lib; {
     description = "markdown-based tool for building manpages";
     homepage = https://rtomayko.github.io/ronn/;
diff --git a/pkgs/tools/misc/pws/default.nix b/pkgs/tools/misc/pws/default.nix
index 7294c61da8fa..2560bd76c847 100644
--- a/pkgs/tools/misc/pws/default.nix
+++ b/pkgs/tools/misc/pws/default.nix
@@ -1,26 +1,15 @@
-{ stdenv, lib, bundlerEnv, ruby, xsel, makeWrapper }:
-
-stdenv.mkDerivation rec {
-  name = "pws-1.0.6";
+{ wrapCommand, lib, bundlerEnv, ruby, xsel }:
 
+let
   env = bundlerEnv {
-    name = "${name}-gems";
-
+    name = "pws-gems";
     inherit ruby;
-
     gemdir = ./.;
   };
-
-  buildInputs = [ makeWrapper ];
-
-  phases = ["installPhase"];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    makeWrapper ${env}/bin/pws $out/bin/pws \
-      --set PATH '"${xsel}/bin/:$PATH"'
-  '';
-
+in wrapCommand "pws" {
+  inherit (env.gems.pws) version;
+  executable = "${env}/bin/pws";
+  makeWrapperArgs = ["--prefix PATH ${xsel}/bin"];
   meta = with lib; {
     description = "Command-line password safe";
     homepage    = https://github.com/janlelis/pws;
