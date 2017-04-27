From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] generic Haskell builder: Don't call `stack setup`.
Date: Thu, 27 Apr 2017 00:42:32 +0000
Message-ID: <25254.patch.139b1377d4f9@nixpkgs.nixlore.dev>
In-Reply-To: <25254@nixpkgs.nixlore.dev>
References: <25254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25254/commits/139b1377d4f9a8c943af79dd245ea9ecf6536567
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stack setup` should not be called inside `nix-build` because
that makes stack download a GHC instead of using nix's one
(the one provided `generic-stack-builder.nix` as the `ghc` argument),
which will not work.
Further evidence for this is that the `stack --nix` support
intentionally uses `--system-ghc` for the same purpose.
---
 pkgs/development/haskell-modules/generic-stack-builder.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-stack-builder.nix b/pkgs/development/haskell-modules/generic-stack-builder.nix
index 1a16cf3683fe..53772b90dfb7 100644
--- a/pkgs/development/haskell-modules/generic-stack-builder.nix
+++ b/pkgs/development/haskell-modules/generic-stack-builder.nix
@@ -37,7 +37,6 @@ stdenv.mkDerivation (args // {
 
   configurePhase = args.configurePhase or ''
     export STACK_ROOT=$NIX_BUILD_TOP/.stack
-    stack setup
   '';
 
   buildPhase = args.buildPhase or "stack build";
