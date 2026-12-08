From: "Maxim" <palshin.maxim.alekseevich@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nyaterm: 2.1.0 -> 2.1.1
Date: Tue, 08 Dec 2026 03:55:08 +0000
Message-ID: <599059.patch.bee1b5c6da64@nixpkgs.nixlore.dev>
In-Reply-To: <599059@nixpkgs.nixlore.dev>
References: <599059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599059/commits/bee1b5c6da645aa066a239e8b8bda0619de3e36f
X-GitHub-Login: maxim-palshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208035508.jsqSjnVjF5IiTamQ4U-owL5zn8Hyqb6u-KXlo8jYwfY@z>

Diff: https://github.com/nyakang/nyaterm/compare/v2.1.0...v2.1.1

Changelog: https://github.com/nyakang/nyaterm/releases/tag/v2.1.1
Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ny/nyaterm/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ny/nyaterm/package.nix b/pkgs/by-name/ny/nyaterm/package.nix
index a80e9c961c9b..17432af094cf 100644
--- a/pkgs/by-name/ny/nyaterm/package.nix
+++ b/pkgs/by-name/ny/nyaterm/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  rustPlatform,
+  rustPackages_1_100,
   fetchFromGitHub,
   aws-lc,
   cmake,
@@ -24,19 +24,20 @@
   xdg-utils,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+# GPUI uses std::mem::DropGuard, stabilized in Rust 1.100.
+rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nyaterm";
-  version = "2.1.0";
+  version = "2.1.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "nyakang";
     repo = "nyaterm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XbUy5A3voZKWaC0ehg4+S/78wIfw8ovwvOJ65hFk4o0=";
+    hash = "sha256-dc3kowDZohYZU/50TMtD4R/afzyxXSuxsgt9SWnfTkI=";
   };
 
-  cargoHash = "sha256-pOGJdOcezljhAzKHkbEDdPvQU9HE4YX6hskMzzWLlTo=";
+  cargoHash = "sha256-z6zRiS8+2Ye8OpqcXGnTZwrEJ6FJ0KIKroGf9AYG1mo=";
 
   nativeBuildInputs = [
     cmake
