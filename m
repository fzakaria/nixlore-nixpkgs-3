From: "Adelbert Chang" <Adelbert.Chang@target.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildRustPackage: use optionalString instead of empty else branch
Date: Tue, 14 May 2019 23:04:08 +0000
Message-ID: <61521.patch.8a734e34f3ba@nixpkgs.nixlore.dev>
In-Reply-To: <61521@nixpkgs.nixlore.dev>
References: <61521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61521/commits/8a734e34f3babee69fe5815107d149d54ca217cd
X-GitHub-Login: adelbertc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 7768ee54a2a3..78c39d88d454 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -45,9 +45,6 @@ let
   ccForHost="${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
   cxxForHost="${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
   releaseDir = "target/${stdenv.hostPlatform.config}/${buildType}";
-
-  releaseFlag = if buildType == "release" then "--release" else "";
-
 in stdenv.mkDerivation (args // {
   inherit cargoDeps;
 
@@ -105,7 +102,7 @@ in stdenv.mkDerivation (args // {
       "CC_${stdenv.hostPlatform.config}"="${ccForHost}" \
       "CXX_${stdenv.hostPlatform.config}"="${cxxForHost}" \
       cargo build \
-        ${releaseFlag} \
+        ${stdenv.lib.optionalString (buildType == "release") "--release"} \
         --target ${stdenv.hostPlatform.config} \
         --frozen ${concatStringsSep " " cargoBuildFlags}
     )
