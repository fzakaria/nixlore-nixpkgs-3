From: "Tim Digel" <tim.digel@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] Changes ec-compiler package
Date: Fri, 11 Nov 2016 08:41:47 +0000
Message-ID: <20338.patch.1ebc29d0279f@nixpkgs.nixlore.dev>
In-Reply-To: <20338@nixpkgs.nixlore.dev>
References: <20338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20338/commits/1ebc29d0279f0c6131c802bcbec63388496d7277
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 29 +++++++++++++++++++----------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c793fd01d75..6a10af1fa71c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4434,16 +4434,25 @@ in
 
   drumstick = callPackage ../development/libraries/drumstick { };
 
-  ec-compiler = rec {
-    erlang = callPackage ../development/interpreters/erlang/R18.nix { 
-      inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
-    };
-
-    elixir = callPackage ../development/interpreters/elixir { };
-
-    nodejs = callPackage ../development/web/nodejs/v6.nix { 
-      libtool = darwin.cctools;
-    };
+  #ec-compiler2 = rec {
+  #  erlang = callPackage ../development/interpreters/erlang/R18.nix { 
+  #    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
+  #  };
+  #
+  #  elixir = callPackage ../development/interpreters/elixir { };
+  #
+  #  nodejs = callPackage ../development/web/nodejs/v6.nix { 
+  #    libtool = darwin.cctools;
+  #  };
+  #};
+
+  ec-compiler = with pkgs; buildEnv {
+    name = "ec-compiler";
+    paths = [
+      erlangR18
+      elixir
+      nodejs
+    ];
   };
   
   ecl = callPackage ../development/compilers/ecl { };
