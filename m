From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] omp: fix support for rust less than 1.102
Date: Tue, 29 Dec 2026 18:39:32 +0000
Message-ID: <609054.patch.f32a2a0f2ce2@nixpkgs.nixlore.dev>
In-Reply-To: <609054@nixpkgs.nixlore.dev>
References: <609054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609054/commits/f32a2a0f2ce209ffdc1926ad21b10af4b2efaba1
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI GPT-6.2 Sol in pi/1.12.0
---
 pkgs/by-name/om/omp/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index b81a5a60ce2c..9d0fa73a3f97 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -47,7 +47,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-XNJU8Gl4IB86I9g+QLzxKQmlfz75rkCe6EGebHOfSnU=";
+    hash = "sha256-UsPFmdH7fcV8ic+jDt1r2Om6QUDq3skHAHCMQh7oEes=";
+
+    # Older Cargo cannot read Tern's workspace manifest during vendoring.
+    # not conditional on rust version because affects hash
+    postBuild = ''
+      for manifest in "$out"/git/*/lib/cfg/Cargo.toml; do
+        tern="''${manifest%/lib/cfg/Cargo.toml}"
+        substituteInPlace "$tern/Cargo.toml" "$tern/.cargo/config.toml" \
+          --replace-fail 'trim-paths = "all"' ""
+      done
+    '';
   };
 
   postPatch = ''
@@ -61,6 +71,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'checksum-freshness = true' "" \
       --replace-fail 'fingerprint = "content"' "" \
       --replace-fail 'trim-paths = "all"' ""
+
+    substituteInPlace "$cargoDepsCopy"/source-git-*/etude-*/Cargo.toml \
+      --replace-fail 'rust-version = "1.102"' 'rust-version = "1.100"'
   ''
   + lib.optionalString (lib.versionOlder rustPlatform.rust.rustc.version "1.101") ''
     substituteInPlace Cargo.toml \
