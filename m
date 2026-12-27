From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghost-cli: 1.32.2 -> 1.35.1
Date: Sun, 27 Dec 2026 20:25:46 +0000
Message-ID: <608206.patch.a8ed6a153d42@nixpkgs.nixlore.dev>
In-Reply-To: <608206@nixpkgs.nixlore.dev>
References: <608206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608206/commits/a8ed6a153d4207650cd23afc09292b41247f6b22
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TryGhost/Ghost-CLI/compare/v1.32.2...v1.35.1
Changelog: https://github.com/TryGhost/Ghost-CLI/releases?page=1#release-v1.35.1

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/gh/ghost-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghost-cli/package.nix b/pkgs/by-name/gh/ghost-cli/package.nix
index 238f1965c6ef..63c01016dd40 100644
--- a/pkgs/by-name/gh/ghost-cli/package.nix
+++ b/pkgs/by-name/gh/ghost-cli/package.nix
@@ -13,20 +13,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ghost-cli";
-  version = "1.32.2";
+  version = "1.35.1";
 
   src = fetchFromGitHub {
     owner = "TryGhost";
     repo = "Ghost-CLI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wXdMNREukjp3ozyBOM1JuAvEAcsTf+5mvWPTTNf2+o8=";
+    hash = "sha256-TuBHmb/yjLg8I4rEq1A8FzJwdOIIW5e76dNn5rQwJ6Y=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-u9g/EupJEkgq7vJMh+hkwNXj8d7oD9/5y83x4fJhLII=";
+    hash = "sha256-K4Y3NRGVnVdshLhuu3JLW5naUyVn/URyMtkKr01wc0U=";
   };
 
   nativeBuildInputs = [
