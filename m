From: "Raymond Gauthier" <jraygauthier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix expression error.
Date: Thu, 20 Nov 2014 05:12:06 +0000
Message-ID: <5060.patch.97d31e288de7@nixpkgs.nixlore.dev>
In-Reply-To: <5060@nixpkgs.nixlore.dev>
References: <5060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5060/commits/97d31e288de751a3a010398d637345b56376d1d2
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cabal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/cabal/default.nix b/pkgs/build-support/cabal/default.nix
index 52aba3fb6fb9..de0b2d139244 100644
--- a/pkgs/build-support/cabal/default.nix
+++ b/pkgs/build-support/cabal/default.nix
@@ -107,7 +107,7 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
               if "7.8.3" == ghc.version then 
                 ghc783NativePkgsFNames
             else
-                []; // TODO: Should be replace by native packages listing for other ghc versions.
+                []; # TODO: Should be replace by native packages listing for other ghc versions.
 
             isHaskellPkg = x: (x ? pname) && (x ? version);
             isGhcPkg = x: (isHaskellPkg x) && (stdenv.lib.any (ghcPkgFn: x.fname == ghcPkgFn) ghcNativePkgsFNames);
