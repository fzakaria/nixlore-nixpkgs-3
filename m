From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pypi2nix: use fetchFromGitHub
Date: Wed, 25 Oct 2017 13:33:02 +0000
Message-ID: <30792.patch.e44de64750ca@nixpkgs.nixlore.dev>
In-Reply-To: <30792@nixpkgs.nixlore.dev>
References: <30792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30792/commits/e44de64750cae1d094620050082d79ea7d7a69f7
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pypi2nix/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/pypi2nix/default.nix b/pkgs/development/tools/pypi2nix/default.nix
index cf839072ee65..5bcbacff4b93 100644
--- a/pkgs/development/tools/pypi2nix/default.nix
+++ b/pkgs/development/tools/pypi2nix/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pythonPackages, zip, makeWrapper, nix, nix-prefetch-git
+{ stdenv, fetchFromGitHub, fetchurl, pythonPackages, zip, makeWrapper, nix, nix-prefetch-git
 , nix-prefetch-hg
 }:
 
@@ -6,9 +6,11 @@ let
 
   version = "1.8.1";
 
-  src = fetchurl {
-    url = "https://github.com/garbas/pypi2nix/archive/v${version}.tar.gz";
-    sha256 = "1ynqfm77a2icbqx2y7srgx8agzxqc7y171h9f36mabjh2ph0p02a";
+  src = fetchFromGitHub {
+    owner = "garbas";
+    repo = "pypi2nix";
+    rev = "v${version}";
+    sha256 = "039a2ys7ijzi2sa2haa6a8lbhncvd1wfsi6gcy9vm02gi31ghzyb";
   };
 
   click = fetchurl {
