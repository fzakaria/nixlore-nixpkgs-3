From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] racerd: remove 'import <nixpkgs> {}' from derivation.
Date: Sun, 15 Sep 2019 20:42:05 +0000
Message-ID: <68861.patch.8695a6d8d4dd@nixpkgs.nixlore.dev>
In-Reply-To: <68861@nixpkgs.nixlore.dev>
References: <68861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68861/commits/8695a6d8d4dd58a69444f19dde5a5f6b4bb29e68
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 pkgs/development/tools/rust/racerd/default.nix | 6 ++----
 pkgs/top-level/all-packages.nix                | 4 +++-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/rust/racerd/default.nix b/pkgs/development/tools/rust/racerd/default.nix
index 64ad912bbaef..fab0dc05c450 100644
--- a/pkgs/development/tools/rust/racerd/default.nix
+++ b/pkgs/development/tools/rust/racerd/default.nix
@@ -1,9 +1,7 @@
-{ stdenv, fetchFromGitHub, rustPlatform, makeWrapper }:
+{ stdenv, fetchFromGitHub, rustPlatform, makeWrapper , Security }:
 
 with rustPlatform;
 
-with import <nixpkgs> {};
-
 buildRustPackage rec {
   pname = "racerd";
   version = "2019-03-20";
@@ -22,7 +20,7 @@ buildRustPackage rec {
   cargoSha256 = "15894qr0kpp5kivx0p71zmmfhfh8in0ydkvfirxh2r12x0r2jhdd";
 
   buildInputs = [ makeWrapper ]
-    ++ (if stdenv.isDarwin then [ darwin.apple_sdk.frameworks.Security ] else []);
+                ++ stdenv.lib.optional stdenv.isDarwin Security;
 
   RUST_SRC_PATH = rustPlatform.rustcSrc;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db16c9d5143f..83f070009d6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8357,7 +8357,9 @@ in
   rustracer = callPackage ../development/tools/rust/racer {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
-  rustracerd = callPackage ../development/tools/rust/racerd { };
+  rustracerd = callPackage ../development/tools/rust/racerd {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
   rust-bindgen = callPackage ../development/tools/rust/bindgen { };
   rust-cbindgen = callPackage ../development/tools/rust/cbindgen {
     inherit (darwin.apple_sdk.frameworks) Security;
