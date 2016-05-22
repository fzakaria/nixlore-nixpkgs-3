From: "Utku Demir" <utdemir@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove servant overrides from configuration-ghc8
Date: Sun, 22 May 2016 19:37:23 +0000
Message-ID: <15629.patch.8d0c9eac1e2b@nixpkgs.nixlore.dev>
In-Reply-To: <15629@nixpkgs.nixlore.dev>
References: <15629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15629/commits/8d0c9eac1e2bb3005f09a2925ee8aacb0eda3cb9
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since servant-0.7 series are now default on hackage-packages.nix
---
 pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
index b7195ac60c7c..a643ad6f16a2 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-8.0.x.nix
@@ -112,10 +112,6 @@ self: super: {
 
   sdl2           = doJailbreak super.sdl2;
 
-  servant        = dontCheck (doJailbreak super.servant_0_7);
-  servant-client = dontCheck (doJailbreak super.servant-client_0_7);
-  servant-server = dontCheck (doJailbreak super.servant-server_0_7);
-
   # packaged shelly 1.6.6 complains: time >=1.3 && <1.6
   shelly         = doJailbreak super.shelly;
 
