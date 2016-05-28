From: "rushmorem" <rushmore@webenchanter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo: 0.9.0 -> 0.10.0
Date: Sat, 28 May 2016 11:46:46 +0000
Message-ID: <15774.patch.55770531e62d@nixpkgs.nixlore.dev>
In-Reply-To: <15774@nixpkgs.nixlore.dev>
References: <15774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15774/commits/55770531e62d22591e5e1bb7bafb9dfc9142a409
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/cargo/default.nix  | 2 +-
 pkgs/development/tools/build-managers/cargo/snapshot.nix | 2 +-
 pkgs/top-level/rust-packages.nix                         | 6 +++---
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/build-managers/cargo/default.nix b/pkgs/development/tools/build-managers/cargo/default.nix
index 2d7cdc365040..a6dea8492a56 100644
--- a/pkgs/development/tools/build-managers/cargo/default.nix
+++ b/pkgs/development/tools/build-managers/cargo/default.nix
@@ -7,7 +7,7 @@ with rustPlatform;
 
 with ((import ./common.nix) {
   inherit stdenv rustc;
-  version = "0.9.0";
+  version = "homu-tmp";
 });
 
 buildRustPackage rec {
diff --git a/pkgs/development/tools/build-managers/cargo/snapshot.nix b/pkgs/development/tools/build-managers/cargo/snapshot.nix
index 62539c2c7328..40e83bae4054 100644
--- a/pkgs/development/tools/build-managers/cargo/snapshot.nix
+++ b/pkgs/development/tools/build-managers/cargo/snapshot.nix
@@ -2,7 +2,7 @@
 
 /* Cargo binary snapshot */
 
-let snapshotDate = "2016-01-31";
+let snapshotDate = "2016-05-24";
 in
 
 with ((import ./common.nix) {
diff --git a/pkgs/top-level/rust-packages.nix b/pkgs/top-level/rust-packages.nix
index 7eb902ef28c6..0b177554e26d 100644
--- a/pkgs/top-level/rust-packages.nix
+++ b/pkgs/top-level/rust-packages.nix
@@ -7,15 +7,15 @@
 { runCommand, fetchFromGitHub, git }:
 
 let
-  version = "2016-05-12";
-  rev = "5b7ac517f63cfc380f018445920aac322ae19b6f";
+  version = "2016-05-28";
+  rev = "aeeddbc293405235d46a99c362ed7e6946691937";
 
   src = fetchFromGitHub {
       inherit rev;
 
       owner = "rust-lang";
       repo = "crates.io-index";
-      sha256 = "0g50hjbvfjgi7j26b9n018vgh7sxvzq8lwzchk0zavirsxhnzxni";
+      sha256 = "1sz0b56r6zssm1zx3d0i3gvh9iq63dhpggpf11v1clb749whms8v";
   };
 
 in
