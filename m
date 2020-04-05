From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/50] gnuradio: make wrapper support extraPythonPackages
Date: Sun, 05 Apr 2020 21:49:02 +0000
Message-ID: <84401.patch.432ed9cb5aa4@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/432ed9cb5aa46e7c2a1d3fa986da3970989b60be
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/wrapper.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
index 61a20572e72b..db665f156430 100644
--- a/pkgs/applications/radio/gnuradio/wrapper.nix
+++ b/pkgs/applications/radio/gnuradio/wrapper.nix
@@ -2,17 +2,19 @@
 , unwrapped
 , makeWrapper
 , python
+, extraPythonPackages ? []
+, extraPaths ? []
 }:
 
 symlinkJoin rec {
   name = "${unwrapped.name}-wrapped";
-  paths = [ unwrapped ];
+  paths = [ unwrapped ] ++ extraPaths;
   # TODO:
   # Try to build unwrapped with propagatedBuildInputs = [ pythonEnv ] and test
   # if the unwrapped.pythonEnv is still not different then this pythonEnv
   # This is the real environment that'll be when shebanging the scripts
   pythonEnv = python.buildEnv.override { 
-    extraLibs = unwrapped.pythonEnvInputs;
+    extraLibs = unwrapped.pythonEnvInputs ++ extraPythonPackages;
     postBuild = ''
       ln -s ${unwrapped}/${python.sitePackages}/* -t $out/${python.sitePackages}
     '';
