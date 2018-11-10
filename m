From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nailgun: 0.9.1 -> 1.0.0
Date: Sat, 10 Nov 2018 23:07:27 +0000
Message-ID: <50211.patch.ebf45995338a@nixpkgs.nixlore.dev>
In-Reply-To: <50211@nixpkgs.nixlore.dev>
References: <50211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50211/commits/ebf45995338aa2a2f025696baa42373769bbf57b
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release officially announces Nailgun as production-ready. In this release, package namespaces were changed to com.facebook to indicate code ownership, so some code changes might be required when upgrading from 0.9.* to 1.0.0. All APIs remain the same as 0.9.3.
---
 pkgs/development/tools/nailgun/default.nix | 24 ++++++++++------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/nailgun/default.nix b/pkgs/development/tools/nailgun/default.nix
index 6a34c1c130d9..a0a516951dea 100644
--- a/pkgs/development/tools/nailgun/default.nix
+++ b/pkgs/development/tools/nailgun/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchMavenArtifact, fetchFromGitHub, jre, makeWrapper }:
 
 let
-  version = "0.9.1";
+  version = "1.0.0";
   nailgun-server = fetchMavenArtifact {
-    groupId = "com.martiansoftware";
+    groupId = "com.facebook";
     artifactId = "nailgun-server";
     inherit version;
-    sha256 = "09ggkkd1s58jmpc74s6m10d3hyf6bmif31advk66zljbpykgl625";
+    sha256 = "1mk8pv0g2xg9m0gsb96plbh6mc24xrlyrmnqac5mlbl4637l4q95";
   };
 in
 stdenv.mkDerivation rec {
@@ -15,25 +15,23 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "martylamb";
     repo = "nailgun";
-    rev = "1ad9ad9d2d17c895144a9ee0e7acb1d3d90fb66f";
-    sha256 = "1f8ac5kg7imhix9kqdzwiav1bxh8vljv2hb1mq8yz4rqsrx2r4w3";
+    rev = "nailgun-all-v${version}";
+    sha256 = "1syyk4ss5vq1zf0ma00svn56lal53ffpikgqgzngzbwyksnfdlh6";
   };
 
-  makeFlags = "PREFIX=$(out)";
+  makeFlags = [ "PREFIX=$(out)" ];
 
-  buildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    install -D ng $out/bin/ng
+  nativeBuildInputs = [ makeWrapper ];
 
+  postInstall = ''
     makeWrapper ${jre}/bin/java $out/bin/ng-server \
-      --add-flags '-cp ${nailgun-server.jar}:$CLASSPATH com.martiansoftware.nailgun.NGServer'
+      --add-flags '-classpath ${nailgun-server.jar}:$CLASSPATH com.facebook.nailgun.NGServer'
   '';
 
   meta = with stdenv.lib; {
     description = "Client, protocol, and server for running Java programs from the command line without incurring the JVM startup overhead";
-    homepage = http://martiansoftware.com/nailgun/;
-    license = licenses.apsl20;
+    homepage = http://www.martiansoftware.com/nailgun/;
+    license = licenses.asl20;
     platforms = platforms.linux;
     maintainers = with maintainers; [ volth ];
   };
