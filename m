From: "Tim Digel" <tim.digel@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] revert to original file
Date: Thu, 06 Oct 2016 06:44:44 +0000
Message-ID: <19287.patch.fcfb81f4e663@nixpkgs.nixlore.dev>
In-Reply-To: <19287@nixpkgs.nixlore.dev>
References: <19287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19287/commits/fcfb81f4e663c487133ff57ad144a6682bc2caaf
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 21 ---------------------
 1 file changed, 21 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8dbd71bcb74b..1b66f7f48e37 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4464,27 +4464,6 @@ in
 
   drumstick = callPackage ../development/libraries/drumstick { };
 
-  #ec-compiler2 = rec {
-  #  erlang = callPackage ../development/interpreters/erlang/R18.nix { 
-  #    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
-  #  };
-  #
-  #  elixir = callPackage ../development/interpreters/elixir { };
-  #
-  #  nodejs = callPackage ../development/web/nodejs/v6.nix { 
-  #    libtool = darwin.cctools;
-  #  };
-  #};
-
-  ec-compiler = with pkgs; buildEnv {
-    name = "ec-compiler";
-    paths = [
-      erlangR18
-      elixir
-      nodejs
-    ];
-  };
-  
   ecl = callPackage ../development/compilers/ecl { };
 
   eql = callPackage ../development/compilers/eql {};
