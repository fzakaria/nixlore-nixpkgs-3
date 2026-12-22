From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] bustle: 0.13.0 -> 0.14.0
Date: Tue, 22 Dec 2026 20:17:28 +0000
Message-ID: <606108.patch.e4c881ca8edd@nixpkgs.nixlore.dev>
In-Reply-To: <606108@nixpkgs.nixlore.dev>
References: <606108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606108/commits/e4c881ca8eddbb959b1dbad4420cef26f536a27c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://gitlab.gnome.org/World/bustle/-/compare/0.13.0...0.14.0
(cherry picked from commit 0af56a67d2ccd335868d4ac003a6450311ec9869)
---
 pkgs/by-name/bu/bustle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/bustle/package.nix b/pkgs/by-name/bu/bustle/package.nix
index ebdf1210d462..6d76109e2a92 100644
--- a/pkgs/by-name/bu/bustle/package.nix
+++ b/pkgs/by-name/bu/bustle/package.nix
@@ -19,19 +19,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bustle";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "bustle";
     tag = finalAttrs.version;
-    hash = "sha256-+Pl4ze1nrC27NIfJ4FNc3iqYWBtCBpHp2zZNAxAPbJk=";
+    hash = "sha256-wpJGmHIpu1hlUmyxHQEiIrsMvW6hs8ElgZXCu37INSs=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-el1zVFE8hsmIisHO+btvnA0WVN9bN8iuVPaSF02ovCI=";
+    hash = "sha256-YtyvAFnJOYaIaWDiPdSXQzh0UQADSiq/8BlgfR51xD8=";
   };
 
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
