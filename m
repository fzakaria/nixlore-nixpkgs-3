From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libyaml: update from 0.1.7 to 0.2.1
Date: Sun, 26 Aug 2018 19:47:02 +0000
Message-ID: <45658.patch.6eed543d67c1@nixpkgs.nixlore.dev>
In-Reply-To: <45658@nixpkgs.nixlore.dev>
References: <45658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45658/commits/6eed543d67c18bca12d956e194fabbc365d9743b
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, this update break the test suite of pythonPackages.pyyaml (version
3.13), which is odd because both packages come from the same upstream authors
and both have been released together. Needs investigation.

Related to https://github.com/NixOS/cabal2nix/issues/372.
---
 pkgs/development/libraries/libyaml/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libyaml/default.nix b/pkgs/development/libraries/libyaml/default.nix
index 45e15c82966e..734c9a0a901d 100644
--- a/pkgs/development/libraries/libyaml/default.nix
+++ b/pkgs/development/libraries/libyaml/default.nix
@@ -1,16 +1,17 @@
 { stdenv, fetchurl }:
 let
-  # 0.2.1 broke the tests of pythonPackages.pyyaml 3.13
-  version = "0.1.7";
+  version = "0.2.1";
 in
 stdenv.mkDerivation {
   name = "libyaml-${version}";
 
   src = fetchurl {
     url = "https://pyyaml.org/download/libyaml/yaml-${version}.tar.gz";
-    sha256 = "0a87931cx5m14a1x8rbjix3nz7agrcgndf4h392vm62a4rby9240";
+    sha256 = "1karpcfgacgppa82wm2drcfn2kb6q2wqfykf5nrhy20sci2i2a3q";
   };
 
+  doCheck = true;
+
   meta = with stdenv.lib; {
     homepage = https://pyyaml.org/;
     description = "A YAML 1.1 parser and emitter written in C";
