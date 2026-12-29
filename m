From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] katvan: fix build with cargo 1.100
Date: Tue, 29 Dec 2026 11:28:53 +0000
Message-ID: <608888.patch.d066efc2557a@nixpkgs.nixlore.dev>
In-Reply-To: <608888@nixpkgs.nixlore.dev>
References: <608888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608888/commits/d066efc2557a5fbdc4b81c295ea110be595c73a8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/ka/katvan/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ka/katvan/package.nix b/pkgs/by-name/ka/katvan/package.nix
index e78bb4070797..a3406121e592 100644
--- a/pkgs/by-name/ka/katvan/package.nix
+++ b/pkgs/by-name/ka/katvan/package.nix
@@ -57,6 +57,17 @@ stdenv.mkDerivation (finalAttrs: {
     export CARGO_HOME=$PWD/.cargo
   '';
 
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
+
   cargoRoot = "typstdriver/rust";
 
   nativeBuildInputs = [
