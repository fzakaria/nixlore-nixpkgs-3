From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hyprlock: enable strictDeps and structuredAttrs
Date: Sun, 27 Dec 2026 19:36:42 +0000
Message-ID: <608186.patch.488b5e07f52a@nixpkgs.nixlore.dev>
In-Reply-To: <608186@nixpkgs.nixlore.dev>
References: <608186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608186/commits/488b5e07f52a8e3fdbafc05cf0e702d80600b6b3
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/hy/hyprlock/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
index 20fcae5ab56d..23d70d4db783 100644
--- a/pkgs/by-name/hy/hyprlock/package.nix
+++ b/pkgs/by-name/hy/hyprlock/package.nix
@@ -22,6 +22,9 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprlock";
   version = "0.9.8";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprlock";
@@ -33,7 +36,6 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
     cmake
     hyprwayland-scanner
     pkg-config
-    wayland-scanner
   ];
 
   buildInputs = [
@@ -46,6 +48,7 @@ gcc16Stdenv.mkDerivation (finalAttrs: {
     sdbus-cpp_2
     wayland
     wayland-protocols
+    wayland-scanner # provides wayland.xml via pkg-config
   ];
 
   cmakeBuildType = "RelWithDebInfo";
