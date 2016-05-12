From: "Sumit Vij" <sumit.vij@lookout.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] dd-agent: 5.5.2 -> 5.7.4
Date: Thu, 12 May 2016 05:55:13 +0000
Message-ID: <15400.patch.332075022a16@nixpkgs.nixlore.dev>
In-Reply-To: <15400@nixpkgs.nixlore.dev>
References: <15400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15400/commits/332075022a16c17c5380aa4ae98b9d6523fb912e
X-GitHub-Login: thedebugger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add jmxfetch.py support
---
 pkgs/tools/networking/dd-agent/default.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/dd-agent/default.nix b/pkgs/tools/networking/dd-agent/default.nix
index 4d66565406c2..6e587706b1ea 100644
--- a/pkgs/tools/networking/dd-agent/default.nix
+++ b/pkgs/tools/networking/dd-agent/default.nix
@@ -1,21 +1,23 @@
 { stdenv, fetchFromGitHub, python, pythonPackages, sysstat, unzip, tornado
-, makeWrapper }:
+, makeWrapper, rsync }:
 
+#TODO: update
 stdenv.mkDerivation rec {
-  version = "5.5.2";
+  version = "5.7.4";
   name = "dd-agent-${version}";
 
   src = fetchFromGitHub {
     owner  = "datadog";
     repo   = "dd-agent";
     rev    = version;
-    sha256 = "0ga7h3rdg6q2pi4dxxkird5nf6s6hc13mj1xd9awwpli48gyvxn7";
+    sha256 = "1shjc6d68m725fmpy2fjn4vam23g1wq8z9a0kxsk746ivvnd32fb";
   };
 
   buildInputs = [
     python
     unzip
     makeWrapper
+    rsync
     pythonPackages.psycopg2
     pythonPackages.psutil
     pythonPackages.ntplib
@@ -24,17 +26,24 @@ stdenv.mkDerivation rec {
     pythonPackages.requests
     pythonPackages.pymongo
     pythonPackages.docker
+    pythonPackages.dns
+    pythonPackages.pyvmomi
+    pythonPackages.boto
   ];
   propagatedBuildInputs = [ python tornado ];
 
   buildCommand = ''
     mkdir -p $out/bin
-    cp -R $src $out/agent
+    # https://github.com/DataDog/dd-agent/pull/2013
+    rsync -rv --exclude=conf.d $src/ $out/agent/
     chmod u+w -R $out
     PYTHONPATH=$out/agent:$PYTHONPATH
     ln -s $out/agent/agent.py $out/bin/dd-agent
     ln -s $out/agent/dogstatsd.py $out/bin/dogstatsd
     ln -s $out/agent/ddagent.py $out/bin/dd-forwarder
+    (echo '#!/usr/bin/env python'; cat $out/agent/jmxfetch.py) > $out/agent/jmxfetch
+    chmod 755 $out/agent/jmxfetch
+    ln -s $out/agent/jmxfetch $out/bin/jmxfetch
 
     wrapProgram $out/bin/dd-forwarder \
       --prefix PYTHONPATH : $PYTHONPATH
@@ -42,6 +51,9 @@ stdenv.mkDerivation rec {
       --prefix PYTHONPATH : $PYTHONPATH
     wrapProgram $out/bin/dogstatsd \
       --prefix PYTHONPATH : $PYTHONPATH
+    wrapProgram $out/bin/jmxfetch \
+      --prefix PYTHONPATH : $PYTHONPATH \
+      --prefix CLASSPATH : $out/agent
 
     patchShebangs $out
   '';
