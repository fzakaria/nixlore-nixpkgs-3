From: "Anton Kesy" <anton@kesy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsbkb: fix tests under Cargo's new build-dir layout
Date: Sun, 27 Dec 2026 14:36:40 +0000
Message-ID: <608078.patch.fbb13a1ec3dd@nixpkgs.nixlore.dev>
In-Reply-To: <608078@nixpkgs.nixlore.dev>
References: <608078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608078/commits/fbb13a1ec3dd6de7c21c49abbf495cdf9c51dc4f
X-GitHub-Login: antonkesy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CLI unit tests use assert_cmd's Command::cargo_bin("rsbkb"), which
guesses the binary location from the test executable's path. With Cargo's
new build-dir layout the test binary lives under build/rsbkb/<hash>/out/,
so the guess is wrong and 33 tests fail. assert_cmd checks
CARGO_BIN_EXE_rsbkb at runtime first, so export it in preCheck.

Fixes #608035

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/rs/rsbkb/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/rs/rsbkb/package.nix b/pkgs/by-name/rs/rsbkb/package.nix
index 24beb2ccb9f7..e3b47b8a9ea7 100644
--- a/pkgs/by-name/rs/rsbkb/package.nix
+++ b/pkgs/by-name/rs/rsbkb/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   rustPlatform,
   enableAppletSymlinks ? true,
@@ -21,6 +22,11 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-loHsF4fCefT6I0WAbUuP2wmFAdXHNuZokoBQG65ZyoA=";
 
+  # assert_cmd can't find the binary with Cargo's new build-dir layout
+  preCheck = ''
+    export CARGO_BIN_EXE_rsbkb="$PWD/target/${stdenv.hostPlatform.rust.cargoShortTarget}/$cargoBuildType/rsbkb"
+  '';
+
   # Setup symlinks for all the utilities,
   # busybox style
   postInstall = lib.optionalString enableAppletSymlinks ''
