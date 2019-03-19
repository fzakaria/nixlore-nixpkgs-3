From: "Justin Wood" <justin.k.wood@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Rename checkouts to beamDeps in the rebar3 release derivation
Date: Tue, 19 Mar 2019 16:22:32 +0000
Message-ID: <57909.patch.4cfb2c37caa6@nixpkgs.nixlore.dev>
In-Reply-To: <57909@nixpkgs.nixlore.dev>
References: <57909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57909/commits/4cfb2c37caa6600e07df985f094634412891caa6
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also simplified the dependency handling
---
 pkgs/development/beam-modules/rebar3-release.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/beam-modules/rebar3-release.nix b/pkgs/development/beam-modules/rebar3-release.nix
index 837d0ccf15cf..613fb124a18c 100644
--- a/pkgs/development/beam-modules/rebar3-release.nix
+++ b/pkgs/development/beam-modules/rebar3-release.nix
@@ -3,7 +3,7 @@
 
 { name, version
 , src
-, checkouts ? null
+, beamDeps ? []
 , releaseType
 , buildInputs ? []
 , setupHook ? null
@@ -35,7 +35,7 @@ let
     inherit version;
 
     buildInputs = buildInputs ++ [ erlang rebar3 openssl ];
-    propagatedBuildInputs = [checkouts];
+    propagatedBuildInputs = beamDeps;
 
     dontStrip = true;
 
@@ -47,10 +47,11 @@ let
 
     configurePhase = ''
       runHook preConfigure
-      ${if checkouts != null then
-          ''cp --no-preserve=all -R ${checkouts}/_checkouts .''
-        else
-          ''''}
+      rm -rf _build
+      mkdir _build
+      for dep in ${toString beamDeps}; do
+          ln -s $dep _build/
+      done
       runHook postConfigure
     '';
 
