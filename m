From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] taskwarrior3: fix build with cargo 1.100
Date: Tue, 29 Dec 2026 11:28:52 +0000
Message-ID: <608888.patch.1d43c72815b9@nixpkgs.nixlore.dev>
In-Reply-To: <608888@nixpkgs.nixlore.dev>
References: <608888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608888/commits/1d43c72815b9832a5938044f2efba0ec00541224
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/ta/taskwarrior3/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index 8b517f55d71e..85a4518d8967 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -49,6 +49,17 @@ stdenv.mkDerivation (finalAttrs: {
   postUnpack = ''
     export CARGO_HOME=$PWD/.cargo
   '';
+
+  # Since Cargo 1.100, `cargo install` resolves against the `Cargo.lock` packaged
+  # inside the crate, and `--locked` no longer disables that. That lockfile pins
+  # dependency versions our vendor directory does not have, and a directory
+  # source offers exactly one version per crate, so it cannot be satisfied.
+  # Removing it makes Cargo resolve normally, against what we vendored. See:
+  # https://github.com/rust-lang/cargo/issues/17998
+  # https://github.com/NixOS/nixpkgs/issues/608140
+  postPatch = ''
+    rm "$cargoDepsCopy"/source-registry-0/cxxbridge-cmd-*/Cargo.lock
+  '';
   cmakeFlags = [
     (lib.cmakeBool "SYSTEM_CORROSION" true)
   ];
