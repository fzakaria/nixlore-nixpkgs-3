From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] entt: clean up and adopt
Date: Mon, 28 Dec 2026 00:56:01 +0000
Message-ID: <608285.patch.0d49ae0367f2@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/0d49ae0367f222dccd8be5fc1c5229b2d2e72664
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/en/entt/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/en/entt/package.nix b/pkgs/by-name/en/entt/package.nix
index ca34b535c33a..0a0dc9fd358d 100644
--- a/pkgs/by-name/en/entt/package.nix
+++ b/pkgs/by-name/en/entt/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
 }:
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "entt";
   version = "4.0.0";
@@ -11,19 +12,25 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "skypjack";
     repo = "entt";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-+sIe2zn2uY/BHB+KIuJ5+1fa8qDjDnsnLBWk14WuUT0=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [ cmake ];
 
-  cmakeFlags = [ "-DENTT_INSTALL=ON" ];
+  cmakeFlags = [
+    (lib.cmakeBool "ENTT_INSTALL" true)
+  ];
 
   meta = {
+    description = "Header-only library for game programming and much more written in modern C++";
     homepage = "https://github.com/skypjack/entt";
-    description = "Header-only, tiny and easy to use library for game programming and much more written in modern C++";
-    maintainers = [ ];
-    platforms = lib.platforms.all;
+    changelog = "https://github.com/skypjack/entt/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ iamanaws ];
+    platforms = lib.platforms.all;
   };
 })
