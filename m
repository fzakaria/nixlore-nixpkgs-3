From: "Kyle McKean" <mckean.kylej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] move to cide like wrapper
Date: Tue, 02 Aug 2016 14:56:50 +0000
Message-ID: <17453.patch.4599ac665b3c@nixpkgs.nixlore.dev>
In-Reply-To: <17453@nixpkgs.nixlore.dev>
References: <17453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17453/commits/4599ac665b3c37ab617b316828c160721fa787a7
X-GitHub-Login: aljce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/reckon/Gemfile     |  2 +-
 pkgs/tools/text/reckon/default.nix | 30 ++++++++++++++++++++++--------
 2 files changed, 23 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/text/reckon/Gemfile b/pkgs/tools/text/reckon/Gemfile
index 70804234aa1e..f708ddd93664 100644
--- a/pkgs/tools/text/reckon/Gemfile
+++ b/pkgs/tools/text/reckon/Gemfile
@@ -1,2 +1,2 @@
-source "https://rubygems.org"
+source 'https://rubygems.org'
 gem 'reckon'
diff --git a/pkgs/tools/text/reckon/default.nix b/pkgs/tools/text/reckon/default.nix
index f25820842332..92fde0e9cda5 100644
--- a/pkgs/tools/text/reckon/default.nix
+++ b/pkgs/tools/text/reckon/default.nix
@@ -1,12 +1,26 @@
-{ lib, bundlerEnv, ruby }:
+{ stdenv, lib, bundlerEnv, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  name = "reckon-${version}";
+  version = "0.4.4";
+
+  env = bundlerEnv {
+    name = "${name}-gems";
+
+    gemfile = ./Gemfile;
+    lockfile = ./Gemfile.lock;
+    gemset = ./gemset.nix;
+  };
+
+  phases = [ "installPhase" ];
+
+  buildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    makeWrapper ${env}/bin/reckon $out/bin/cide
+  '';
 
-bundlerEnv {
-  name = "reckon";
-  inherit ruby;
-  gemfile = ./Gemfile;
-  lockfile = ./Gemfile.lock;
-  gemset = ./gemset.nix;
- 
   meta = with lib; {
     description = "Flexibly import bank account CSV files into Ledger for command line accounting";
     license = licenses.mit;
