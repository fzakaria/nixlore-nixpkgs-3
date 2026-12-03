From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-leptos: add update script
Date: Thu, 03 Dec 2026 08:14:33 +0000
Message-ID: <596969.patch.6263c26083c4@nixpkgs.nixlore.dev>
In-Reply-To: <596969@nixpkgs.nixlore.dev>
References: <596969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596969/commits/6263c26083c44b80ef6d46f99a437797905e0f01
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-leptos/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-leptos/package.nix b/pkgs/by-name/ca/cargo-leptos/package.nix
index dde3a9581236..a9f47be6d73b 100644
--- a/pkgs/by-name/ca/cargo-leptos/package.nix
+++ b/pkgs/by-name/ca/cargo-leptos/package.nix
@@ -5,6 +5,7 @@
   rustPlatform,
   pkg-config,
   openssl,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-leptos";
@@ -34,6 +35,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildFeatures = [ "no_downloads" ]; # cargo-leptos will try to install missing dependencies on its own otherwise
   doCheck = false; # Check phase tries to query crates.io
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Build tool for the Leptos web framework";
     mainProgram = "cargo-leptos";
