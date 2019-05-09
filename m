From: "Ethan Glasser-Camp" <ethan@betacantrips.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Pass CARGO_HOME on more invocations of cargo
Date: Thu, 09 May 2019 16:04:53 +0000
Message-ID: <61194.patch.d767bcb8b9ac@nixpkgs.nixlore.dev>
In-Reply-To: <61194@nixpkgs.nixlore.dev>
References: <61194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61194/commits/d767bcb8b9ac79270ee24038ac5f00c70fe5753f
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #61192.
---
 pkgs/build-support/rust/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 2579c97b99e8..948fa531c2a8 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -97,6 +97,7 @@ in stdenv.mkDerivation (args // {
 
     (
     set -x
+    export CARGO_HOME=$(pwd)
     env \
       "CC_${stdenv.buildPlatform.config}"="${ccForBuild}" \
       "CXX_${stdenv.buildPlatform.config}"="${cxxForBuild}" \
@@ -121,6 +122,7 @@ in stdenv.mkDerivation (args // {
   checkPhase = args.checkPhase or ''
     runHook preCheck
     echo "Running cargo test"
+    export CARGO_HOME=$(pwd)
     cargo test
     runHook postCheck
   '';
