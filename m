From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] haskell: add more test tool depends
Date: Fri, 13 Jul 2018 21:44:01 +0000
Message-ID: <43498.patch.d65872963bde@nixpkgs.nixlore.dev>
In-Reply-To: <43498@nixpkgs.nixlore.dev>
References: <43498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43498/commits/d65872963bdec4fd39fb9b91faec6b2cddf3d76c
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to get cabal2nix building again.
---
 .../haskell-modules/configuration-common.nix          | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1fb557fc9c79..5ef9ea8298d3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -558,7 +558,7 @@ self: super: {
   vimus = overrideCabal super.vimus (drv: { broken = pkgs.stdenv.isLinux && pkgs.stdenv.isi686; });
 
   # https://github.com/hspec/mockery/issues/6
-  mockery = overrideCabal super.mockery (drv: { preCheck = "export TRAVIS=true"; });
+  mockery = addTestToolDepend (overrideCabal super.mockery (drv: { preCheck = "export TRAVIS=true"; })) self.hspec-discover;
 
   # https://github.com/alphaHeavy/lzma-conduit/issues/5
   lzma-conduit = dontCheck super.lzma-conduit;
@@ -815,7 +815,7 @@ self: super: {
   http-api-data = dontCheck super.http-api-data;
 
   # https://github.com/snoyberg/yaml/issues/106
-  yaml = disableCabalFlag super.yaml "system-libyaml";
+  yaml = addTestToolDepend (disableCabalFlag super.yaml "system-libyaml") self.hspec-discover;
 
   # https://github.com/diagrams/diagrams-lib/issues/288
   diagrams-lib = overrideCabal super.diagrams-lib (drv: { doCheck = !pkgs.stdenv.isi686; });
@@ -1120,4 +1120,11 @@ self: super: {
 
   unliftio = addTestToolDepend super.unliftio self.hspec-discover;
   word8 = addTestToolDepend super.word8 self.hspec-discover;
+  distributive = addTestToolDepend super.distributive self.hspec-discover;
+  facade = addTestToolDepend super.facade self.hspec-discover;
+  logging-facade = addTestToolDepend super.logging-facade self.hspec-discover;
+  interpolate = addTestToolDepend super.interpolate self.hspec-discover;
+  http-types = addTestToolDepend super.http-types self.hspec-discover;
+  invariant = addTestToolDepend super.invariant self.hspec-discover;
+  hpack = addTestToolDepend super.hpack self.hspec-discover;
 }
