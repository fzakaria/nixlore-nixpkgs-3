From: "Gleb Peregud" <gleber.p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] Replace deprecated uniqList with unique function
Date: Sat, 12 Dec 2015 13:16:20 +0000
Message-ID: <11651.patch.13a1ab440c6a@nixpkgs.nixlore.dev>
In-Reply-To: <11651@nixpkgs.nixlore.dev>
References: <11651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11651/commits/13a1ab440c6a1d6b16dd927339f305d3a53139fe
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/erlang-modules/build-hex.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/erlang-modules/build-hex.nix b/pkgs/development/erlang-modules/build-hex.nix
index efeda1c6373c..777a5c5047f4 100644
--- a/pkgs/development/erlang-modules/build-hex.nix
+++ b/pkgs/development/erlang-modules/build-hex.nix
@@ -46,12 +46,8 @@ stdenv.mkDerivation (attrs // {
 
   configurePhase = let
     getDeps = drv: [drv] ++ (map getDeps drv.erlangDeps);
-    recursiveDeps = uniqList {
-       inputList = flatten (map getDeps erlangDeps);
-    };
-    recursivePluginsDeps = uniqList {
-       inputList = flatten (map getDeps pluginDeps);
-    };
+    recursiveDeps = unique (flatten (map getDeps erlangDeps));
+    recursivePluginsDeps = unique (flatten (map getDeps pluginDeps));
   in ''
     runHook preConfigure
     ${concatMapStrings (dep: ''
