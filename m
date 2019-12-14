From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] chicken: fix chicken-4 evaluation
Date: Sat, 14 Dec 2019 15:54:01 +0000
Message-ID: <75654.patch.bc989c0d06d0@nixpkgs.nixlore.dev>
In-Reply-To: <75654@nixpkgs.nixlore.dev>
References: <75654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75654/commits/bc989c0d06d0c7fe3f0334c307451e1fda579a71
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken by: 9b090ccbca3f7dd26d91db06e96e8bf8282c37ca

(cherry picked from commit 6850842719d8bbe750a7a0263d241474edd24ea0)
---
 pkgs/development/compilers/chicken/4/eggDerivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chicken/4/eggDerivation.nix b/pkgs/development/compilers/chicken/4/eggDerivation.nix
index 16f9c413d4c5..cd340c221743 100644
--- a/pkgs/development/compilers/chicken/4/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/4/eggDerivation.nix
@@ -8,7 +8,7 @@
 let
   libPath = "${chicken}/var/lib/chicken/${toString chicken.binaryVersion}/";
   overrides = import ./overrides.nix;
-  baseName = lib.getName name;
+  baseName = stdenv.lib.getName name;
   override = if builtins.hasAttr baseName overrides
    then
      builtins.getAttr baseName overrides
