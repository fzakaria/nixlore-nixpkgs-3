From: "Sam Stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tensorflow-tensorboard: 1.14.0 -> 2.0.0
Date: Thu, 24 Oct 2019 04:07:08 +0000
Message-ID: <71890.patch.81b31f09afa1@nixpkgs.nixlore.dev>
In-Reply-To: <71890@nixpkgs.nixlore.dev>
References: <71890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71890/commits/81b31f09afa1ce3492379b50a9c58aa2dccf6d8f
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow-tensorboard/default.nix     | 8 +++++---
 pkgs/top-level/python-packages.nix                        | 2 +-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow-tensorboard/default.nix b/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
index fa1759119c9e..8a2b48558b50 100644
--- a/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
+++ b/pkgs/development/python-modules/tensorflow-tensorboard/default.nix
@@ -6,6 +6,7 @@
 , markdown
 , futures
 , absl-py
+, wheel
 }:
 
 # tensorflow/tensorboard is built from a downloaded wheel, because
@@ -14,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "tensorflow-tensorboard";
-  version = "1.14.0";
+  version = "2.0.0";
   format = "wheel";
 
   src = fetchPypi ({
@@ -23,10 +24,10 @@ buildPythonPackage rec {
     format = "wheel";
   } // (if isPy3k then {
     python = "py3";
-    sha256 = "1z631614jk5zgasgmwfr33gz8bwv11p9f5llzlwvx3a8rnyv3q2h";
+    sha256 = "0hz9nn4bbr1k5iwdrsrcdvkg36qswqdzbgsrlbkp53ddrhb9cmfk";
   } else {
     python = "py2";
-    sha256 = "1clv29yy942l3mfar2z6wkkk6l18fz7j6mi2dfz24j9dln0scny3";
+    sha256 = "1r44xi5la0iawnnl1asak2j0x9zdgag17s96mp8vw4p84s18qghl";
   }));
 
   propagatedBuildInputs = [
@@ -35,6 +36,7 @@ buildPythonPackage rec {
     protobuf
     markdown
     grpcio absl-py
+    wheel
   ] ++ lib.optional (!isPy3k) futures;
 
   meta = with stdenv.lib; {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1cae92a2c2fe..b421ff6a518f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4347,7 +4347,7 @@ in {
 
   protobuf = callPackage ../development/python-modules/protobuf {
     disabled = isPyPy;
-    doCheck = !isPy3k;
+    doCheck = false;
     protobuf = pkgs.protobuf;
   };
 
