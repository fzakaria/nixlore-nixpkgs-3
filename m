From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghcWithPackages: change name to differentiate from ghc
Date: Wed, 30 Sep 2015 12:33:09 +0000
Message-ID: <10153.patch.7df118e2e417@nixpkgs.nixlore.dev>
In-Reply-To: <10153@nixpkgs.nixlore.dev>
References: <10153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10153/commits/7df118e2e4171d7e4f27cc337bafd6875433f6c7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/with-packages-wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index 740047e2c27f..7b7f04ef5b2d 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -47,7 +47,7 @@ let
 in
 if paths == [] && !withLLVM then ghc else
 buildEnv {
-  inherit (ghc) name;
+  name = "ghc-with-packages-${ghc.version}";
   paths = paths ++ [ghc];
   inherit ignoreCollisions;
   postBuild = ''
