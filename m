From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] dd-agent5: python -> python2
Date: Sat, 11 Jan 2020 23:14:00 +0000
Message-ID: <77535.patch.167508f2668d@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535/commits/167508f2668d79fa746db7ff7297e7efc1236f52
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dd-agent/5.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/dd-agent/5.nix b/pkgs/tools/networking/dd-agent/5.nix
index 98902e9809b9..69a7ad94063e 100644
--- a/pkgs/tools/networking/dd-agent/5.nix
+++ b/pkgs/tools/networking/dd-agent/5.nix
@@ -1,7 +1,7 @@
-{ stdenv, fetchFromGitHub, python
+{ stdenv, fetchFromGitHub, python2
 , unzip, makeWrapper }:
 let
-  python' = python.override {
+  python2' = python2.override {
     packageOverrides = self: super: {
       docker = self.buildPythonPackage rec {
         name = "docker-${version}";
@@ -54,7 +54,7 @@ in stdenv.mkDerivation rec {
   buildInputs = [
     unzip
     makeWrapper
-  ] ++ (with python'.pkgs; [
+  ] ++ (with python2'.pkgs; [
     requests
     psycopg2
     psutil
@@ -66,7 +66,7 @@ in stdenv.mkDerivation rec {
     consul
     docker
   ]);
-  propagatedBuildInputs = with python'.pkgs; [ python tornado ];
+  propagatedBuildInputs = with python2'.pkgs; [ python2 tornado ];
 
   buildCommand = ''
     mkdir -p $out/bin
@@ -83,7 +83,7 @@ in stdenv.mkDerivation rec {
 
     cat > $out/bin/dd-jmxfetch <<EOF
     #!/usr/bin/env bash
-    exec ${python}/bin/python $out/agent/jmxfetch.py $@
+    exec ${python2}/bin/python $out/agent/jmxfetch.py $@
     EOF
     chmod a+x $out/bin/dd-jmxfetch
 
