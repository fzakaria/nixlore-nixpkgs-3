From: "Gleb Peregud" <gleber.p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] Move registry to rebar3, since it needs it itself to be bootstrapped.
Date: Sat, 12 Dec 2015 13:16:25 +0000
Message-ID: <11651.patch.4ba1a51b7ff8@nixpkgs.nixlore.dev>
In-Reply-To: <11651@nixpkgs.nixlore.dev>
References: <11651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11651/commits/4ba1a51b7ff8162a92f624e3ddc7ada21bd8289e
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes rebar3 build a bit more hermetic. Next stage is to pull in
rebar3 plugins dependencies for bootstrap to pick up.
---
 pkgs/development/erlang-modules/build-hex.nix          | 10 ++--------
 pkgs/development/erlang-modules/registrySnapshot.nix   |  8 --------
 .../tools/build-managers/rebar3/default.nix            | 10 +++++++++-
 .../tools/build-managers/rebar3/registrySnapshot.nix   |  8 ++++++++
 4 files changed, 19 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/development/erlang-modules/registrySnapshot.nix
 create mode 100644 pkgs/development/tools/build-managers/rebar3/registrySnapshot.nix

diff --git a/pkgs/development/erlang-modules/build-hex.nix b/pkgs/development/erlang-modules/build-hex.nix
index bb01c3fb505a..041a7db48a9c 100644
--- a/pkgs/development/erlang-modules/build-hex.nix
+++ b/pkgs/development/erlang-modules/build-hex.nix
@@ -22,21 +22,17 @@ stdenv.mkDerivation (attrs // {
     inherit sha256;
   };
 
-  postPatch = let
-    registrySnapshot = import ./registrySnapshot.nix { inherit fetchFromGitHub; };
-  in ''
+  postPatch = ''
     rm -f rebar rebar3
     if [ -e "src/${name}.app.src" ]; then
       sed -i -e 's/{ *vsn *,[^}]*}/{vsn, "${version}"}/' "src/${name}.app.src"
     fi
 
-    # TODO: figure out how to provide 'pc' plugin hermetically
     ${if compilePorts then ''
     echo "{plugins, [pc]}." >> rebar.config
     '' else ''''}
 
-    mkdir -p _build/default/{lib,plugins}/ ./.cache/rebar3/hex/default/
-    zcat ${registrySnapshot}/registry.ets.gz > .cache/rebar3/hex/default/registry
+    ${rebar3.setupRegistry}
 
     ${postPatch}
   '';
@@ -61,8 +57,6 @@ stdenv.mkDerivation (attrs // {
     runHook postConfigure
   '';
 
-  # TODO: figure out how to provide rebar3 a static registry snapshot to make
-  # this hermetic
   buildPhase = ''
     runHook preBuild
     HOME=. rebar3 compile
diff --git a/pkgs/development/erlang-modules/registrySnapshot.nix b/pkgs/development/erlang-modules/registrySnapshot.nix
deleted file mode 100644
index cca3dd0c56b1..000000000000
--- a/pkgs/development/erlang-modules/registrySnapshot.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ fetchFromGitHub }:
-
-fetchFromGitHub {
-  owner = "gleber";
-  repo = "hex-pm-registry-snapshots";
-  rev = "48147b0";
-  sha256 = "0ibfnhrhbka4n6wkhs99fpy3sjab54ip37jgvx2hcfhfr4pxhbxw";
-}
diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
index 2e75a12bbfc6..f905622413ad 100644
--- a/pkgs/development/tools/build-managers/rebar3/default.nix
+++ b/pkgs/development/tools/build-managers/rebar3/default.nix
@@ -1,8 +1,13 @@
-{ stdenv, fetchurl, erlang }:
+{ stdenv, fetchurl, erlang, tree, fetchFromGitHub }:
 
 
 let
   version = "3.0.0-beta.4";
+  registrySnapshot = import ./registrySnapshot.nix { inherit fetchFromGitHub; };
+  setupRegistry = ''
+    mkdir -p _build/default/{lib,plugins,packages}/ ./.cache/rebar3/hex/default/
+    zcat ${registrySnapshot}/registry.ets.gz > .cache/rebar3/hex/default/registry
+  '';
 in
 stdenv.mkDerivation {
   name = "rebar3-${version}";
@@ -13,8 +18,11 @@ stdenv.mkDerivation {
   };
 
   buildInputs = [ erlang ];
+  inherit setupRegistry;
+
 
   buildPhase = ''
+    ${setupRegistry}
     HOME=. escript bootstrap
   '';
   installPhase = ''
diff --git a/pkgs/development/tools/build-managers/rebar3/registrySnapshot.nix b/pkgs/development/tools/build-managers/rebar3/registrySnapshot.nix
new file mode 100644
index 000000000000..cca3dd0c56b1
--- /dev/null
+++ b/pkgs/development/tools/build-managers/rebar3/registrySnapshot.nix
@@ -0,0 +1,8 @@
+{ fetchFromGitHub }:
+
+fetchFromGitHub {
+  owner = "gleber";
+  repo = "hex-pm-registry-snapshots";
+  rev = "48147b0";
+  sha256 = "0ibfnhrhbka4n6wkhs99fpy3sjab54ip37jgvx2hcfhfr4pxhbxw";
+}
