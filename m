From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] rtv: 1.14.1 -> 1.15.1
Date: Tue, 25 Apr 2017 10:43:25 +0000
Message-ID: <25207.patch.7213b3bbdf5f@nixpkgs.nixlore.dev>
In-Reply-To: <25207@nixpkgs.nixlore.dev>
References: <25207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25207/commits/7213b3bbdf5f9c5a1c5708787074ed12f51999ad
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rtv/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/rtv/default.nix b/pkgs/applications/misc/rtv/default.nix
index 20f8df8da482..289dedf35aad 100644
--- a/pkgs/applications/misc/rtv/default.nix
+++ b/pkgs/applications/misc/rtv/default.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchFromGitHub, pkgs, lib, python, pythonPackages }:
 
 pythonPackages.buildPythonApplication rec {
-  version = "1.14.1";
+  version = "1.15.1";
   name = "rtv-${version}";
 
   src = fetchFromGitHub {
     owner = "michael-lazar";
     repo = "rtv";
     rev = "v${version}";
-    sha256 = "03106sdsvj4zjjaqqg7qvm3n959plvy08a6n28ir1yf67kwzsx8a";
+    sha256 = "037dhds1prxj7vsq15dr46wk3pfk3ixr0d60m3h796b6nbc1spya";
   };
 
   propagatedBuildInputs = with pythonPackages; [
@@ -20,6 +20,15 @@ pythonPackages.buildPythonApplication rec {
     praw
     kitchen
     praw
+    vcrpy
+    pylint
+    coverage
+    pytest
+    coveralls
+    contextlib2
+    backports_functools_lru_cache
+    pyyaml
+    docopt
   ] ++ lib.optional (!pythonPackages.isPy3k) futures;
 
   meta = with lib; {
