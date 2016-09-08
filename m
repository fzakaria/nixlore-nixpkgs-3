From: "DerTim1" <tim.digel@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update all-packages.nix
Date: Thu, 08 Sep 2016 07:59:52 +0000
Message-ID: <18418.patch.b52c6fb4a8c8@nixpkgs.nixlore.dev>
In-Reply-To: <18418@nixpkgs.nixlore.dev>
References: <18418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18418/commits/b52c6fb4a8c851931bd52b124da15956e824db57
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 21 ---------------------
 1 file changed, 21 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 690e8c78b49e..bde668f4686a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4444,27 +4444,6 @@ in
   devpi-client = callPackage ../development/tools/devpi-client {};
 
   drumstick = callPackage ../development/libraries/drumstick { };
-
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
   
   ecl = callPackage ../development/compilers/ecl { };
 
