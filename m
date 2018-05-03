From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gllvm: 2018-04-28 -> 1.2.0
Date: Thu, 03 May 2018 00:42:40 +0000
Message-ID: <39900.patch.ef30e659812e@nixpkgs.nixlore.dev>
In-Reply-To: <39900@nixpkgs.nixlore.dev>
References: <39900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39900/commits/ef30e659812ec1ad6e7c093c2ea99476679e45f6
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First tagged release! \o/
---
 pkgs/development/tools/gllvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/gllvm/default.nix b/pkgs/development/tools/gllvm/default.nix
index da8f90cd9406..470ba291825a 100644
--- a/pkgs/development/tools/gllvm/default.nix
+++ b/pkgs/development/tools/gllvm/default.nix
@@ -2,15 +2,15 @@
 
 buildGoPackage rec {
   name = "gllvm-${version}";
-  version = "2018-04-28"; # ~= 1.0.2, but no release tags yet
+  version = "1.2.0";
 
   goPackagePath = "github.com/SRI-CSL/gllvm";
 
   src = fetchFromGitHub {
     owner = "SRI-CSL";
     repo = "gllvm";
-    rev = "7755cdabb9bd2c5115059c13dce986e4e38f624e";
-    sha256 = "0a7mzmshyl4m216cxnar0pzjq98n2678x0czqfxgfdga55xp5frl";
+    rev = "v${version}";
+    sha256 = "0779828kzw9ihdnw5r3h2fzzd8ml8cskyf5hmaqqksinjb7bm3is";
   };
 
   meta = with stdenv.lib; {
