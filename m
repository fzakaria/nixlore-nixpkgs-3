From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modrinth-app-unwrapped: 0.24.0 -> 0.25.0
Date: Sun, 20 Dec 2026 02:50:28 +0000
Message-ID: <604918.patch.aedf199bdd13@nixpkgs.nixlore.dev>
In-Reply-To: <604918@nixpkgs.nixlore.dev>
References: <604918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604918/commits/aedf199bdd132f0d905d5e3bc55cccae26d37dcf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6efc0b40686c81be66801e0e59b3bf36d9d98a80)
---
 pkgs/by-name/mo/modrinth-app-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
index 2589be423ef7..a34db61ad3ee 100644
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
@@ -35,13 +35,13 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "modrinth-app-unwrapped";
-  version = "0.24.0";
+  version = "0.25.0";
 
   src = fetchFromGitHub {
     owner = "modrinth";
     repo = "code";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hvmZNz5n7f9U8aLayWQabMQoe4DH9LAEjxHn1N3spJg=";
+    hash = "sha256-+By7xkzWWJtsxdAJt5/5lH3rsyXDe5m0rRmZpp2eKXo=";
   };
 
   patches = [
@@ -82,7 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     echo 'pmOnFail: warn' >> pnpm-workspace.yaml
   '';
 
-  cargoHash = "sha256-hLYEfi4KvrD0G/RdylnuZRa3l/19yTPmdZLphrGhQok=";
+  cargoHash = "sha256-m0/zDT4JJwJCHUHOMpRTnH+B2d/ECQua0JdBbSLsZB0=";
 
   mitmCache = gradle.fetchDeps {
     inherit (finalAttrs) pname;
@@ -93,7 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     inherit pnpm;
     inherit (finalAttrs) pname version src;
     fetcherVersion = 5;
-    hash = "sha256-ji0BhElj/9ZOcg5yhdTMQI0Znoz8O0tgyrAYSXWSKo0=";
+    hash = "sha256-lOcf2KHVeHXY0jVQf/MF+Xfj+7O+UcFNw8IR8rDc0fw=";
   };
 
   nativeBuildInputs = [
