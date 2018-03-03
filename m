From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pkgs basedir
Date: Sat, 03 Mar 2018 14:20:12 +0000
Message-ID: <36248.patch.9266b11fc913@nixpkgs.nixlore.dev>
In-Reply-To: <36248@nixpkgs.nixlore.dev>
References: <36248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36248/commits/9266b11fc9135e07552b68638aab7910fade4912
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mycroft/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/mycroft/default.nix b/pkgs/servers/mycroft/default.nix
index ea83c3348af0..0e6da4433728 100644
--- a/pkgs/servers/mycroft/default.nix
+++ b/pkgs/servers/mycroft/default.nix
@@ -184,6 +184,8 @@ let
     };
   };
 
+  baseDir = "/var/lib/mycroft";
+
   components = [
     { name = "audio";           bin = false; path = "audio/main.py"; }
     { name = "bus";             bin = false; path = "messagebus/service/main.py"; }
@@ -215,7 +217,7 @@ in py.pkgs.buildPythonApplication rec {
     for f in msm/msm mycroft/configuration/mycroft.conf mycroft/configuration/config.py mycroft/util/log.py ; do
       substituteInPlace $f \
         --replace /etc/mycroft $out/etc/mycroft \
-        --replace /opt/mycroft /var/lib/mycroft
+        --replace /opt/mycroft ${baseDir}
     done
 
     sed -i mycroft/__init__.py \
@@ -250,7 +252,6 @@ in py.pkgs.buildPythonApplication rec {
 
   propagatedBuildInputs = with py.pkgs; [
     adapt-parser
-    # websocket-client
 
     dateutil
     future
@@ -287,6 +288,7 @@ in py.pkgs.buildPythonApplication rec {
 
   dontConfigure = true;
   dontBuild = true;
+  # 2 out of 162 checks are failing
   doCheck = false;
 
   installPhase = let
@@ -309,7 +311,7 @@ in py.pkgs.buildPythonApplication rec {
       cat >> $f << _EOF
       #!${stdenv.shell} -e
 
-      export HOME=/var/lib/mycroft
+      export HOME=$${HOME:-${baseDir}}
       export PATH=$PATH:${lib.makeBinPath [ flac mimic mpg123 ]}
       export PYTHONPATH=$dir:${py.pkgs.makePythonPath propagatedBuildInputs}
 
