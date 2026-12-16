From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] vulkan-tools: 1.4.363.0 -> 1.4.370.0
Date: Wed, 16 Dec 2026 19:15:27 +0000
Message-ID: <603363.patch.93f085403370@nixpkgs.nixlore.dev>
In-Reply-To: <603363@nixpkgs.nixlore.dev>
References: <603363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603363/commits/93f085403370e8ab6599920fe499ec83428c8e2f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/KhronosGroup/Vulkan-Tools/compare/vulkan-sdk-1.4.363.0...vulkan-sdk-1.4.370.0
---
 pkgs/by-name/vu/vulkan-tools/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
index 06e820c6250d..c04db96855a4 100644
--- a/pkgs/by-name/vu/vulkan-tools/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools/package.nix
@@ -15,7 +15,6 @@
   libxrandr,
   vulkan-headers,
   vulkan-loader,
-  vulkan-volk,
   wayland,
   wayland-protocols,
   wayland-scanner,
@@ -24,13 +23,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vulkan-tools";
-  version = "1.4.363.0";
+  version = "1.4.370.0";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-Tools";
     rev = "vulkan-sdk-${version}";
-    hash = "sha256-N0N4ORT1gNe3SWu28498j/UzACBxgkVujTADhegBWIs=";
+    hash = "sha256-YmpNpfbvWkEsScMjX790tW+E/FZt8cVTddPfSbGLnC4=";
   };
 
   patches = [ ./wayland-scanner.patch ];
@@ -46,7 +45,6 @@ stdenv.mkDerivation rec {
     glslang
     vulkan-headers
     vulkan-loader
-    vulkan-volk
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libffi
