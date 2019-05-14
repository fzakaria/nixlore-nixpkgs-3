From: "Adelbert Chang" <Adelbert.Chang@target.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildRustPackage: fix cargo flag for release/debug build
Date: Tue, 14 May 2019 23:04:07 +0000
Message-ID: <61521.patch.b49d66d94306@nixpkgs.nixlore.dev>
In-Reply-To: <61521@nixpkgs.nixlore.dev>
References: <61521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61521/commits/b49d66d94306f4a98b943fe6a9f80f324e3e089c
X-GitHub-Login: adelbertc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous behavior did not actually allow for "debug" build as it would
try to pass --debug to cargo, which is not a valid flag.
---
 pkgs/build-support/rust/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 2579c97b99e8..7768ee54a2a3 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -46,6 +46,8 @@ let
   cxxForHost="${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
   releaseDir = "target/${stdenv.hostPlatform.config}/${buildType}";
 
+  releaseFlag = if buildType == "release" then "--release" else "";
+
 in stdenv.mkDerivation (args // {
   inherit cargoDeps;
 
@@ -103,7 +105,7 @@ in stdenv.mkDerivation (args // {
       "CC_${stdenv.hostPlatform.config}"="${ccForHost}" \
       "CXX_${stdenv.hostPlatform.config}"="${cxxForHost}" \
       cargo build \
-        --${buildType} \
+        ${releaseFlag} \
         --target ${stdenv.hostPlatform.config} \
         --frozen ${concatStringsSep " " cargoBuildFlags}
     )
