From: "Florent Becker" <Florent.Becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustPackage: inherit preUnpack
Date: Mon, 29 May 2017 09:51:52 +0000
Message-ID: <26206.patch.3cd718927d52@nixpkgs.nixlore.dev>
In-Reply-To: <26206@nixpkgs.nixlore.dev>
References: <26206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26206/commits/3cd718927d521a71aee6b6b4ca6bc90cdbac9286
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default.nix    | 3 ++-
 pkgs/build-support/rust/fetchcargo.nix | 5 +++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 2275a065594f..fbdb7a3c8b52 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -8,6 +8,7 @@
 , cargoUpdateHook ? ""
 , cargoDepsHook ? ""
 , cargoBuildFlags ? []
+, preUnpack ? ""
 , ... } @ args:
 
 let
@@ -16,7 +17,7 @@ let
   };
 
   cargoDeps = fetchDeps {
-    inherit name src srcs sourceRoot cargoUpdateHook;
+    inherit name src srcs preUnpack sourceRoot cargoUpdateHook;
     sha256 = depsSha256;
   };
 
diff --git a/pkgs/build-support/rust/fetchcargo.nix b/pkgs/build-support/rust/fetchcargo.nix
index 0c9625e51405..fa4a1a603606 100644
--- a/pkgs/build-support/rust/fetchcargo.nix
+++ b/pkgs/build-support/rust/fetchcargo.nix
@@ -1,10 +1,11 @@
 { stdenv, cacert, git, rust, rustRegistry }:
-{ name ? "cargo-deps", src, srcs, sourceRoot, sha256, cargoUpdateHook ? "" }:
+{ name ? "cargo-deps", src, srcs, sourceRoot, sha256,
+  cargoUpdateHook ? "", preUnpack }:
 
 stdenv.mkDerivation {
   name = "${name}-fetch";
   buildInputs = [ rust.cargo rust.rustc git ];
-  inherit src srcs sourceRoot rustRegistry cargoUpdateHook;
+  inherit src srcs sourceRoot preUnpack rustRegistry cargoUpdateHook;
 
   phases = "unpackPhase installPhase";
 
