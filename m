From: "Alexander the OK" <34601766+shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-tools: only add WSI libraries to Linux RPATH
Date: Tue, 17 Nov 2026 21:54:59 +0000
Message-ID: <589648.patch.72f1c3ee59aa@nixpkgs.nixlore.dev>
In-Reply-To: <589648@nixpkgs.nixlore.dev>
References: <589648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589648/commits/72f1c3ee59aa7520b5c3a0b1b8738d3ad6772955
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vkcube dlopens its WSI libraries at runtime, so they must be on the
runpath. Adding wayland to libraryPath unconditionally broke evaluation
on Darwin, where wayland is not supported. Guard libx11, libxcb and
wayland with stdenv.hostPlatform.isLinux; Darwin keeps the original
vulkan-loader-only runpath.

Fixes #586660.

Assisted-by: OpenCode (Inkling 2 Small Free)
---
 pkgs/by-name/vu/vulkan-tools/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
index 06e820c6250d..a521332f492b 100644
--- a/pkgs/by-name/vu/vulkan-tools/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools/package.nix
@@ -63,7 +63,14 @@ stdenv.mkDerivation rec {
     moltenvk.dev
   ];
 
-  libraryPath = lib.strings.makeLibraryPath [ vulkan-loader ];
+  libraryPath = lib.strings.makeLibraryPath (
+    [ vulkan-loader ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libx11
+      libxcb
+      wayland
+    ]
+  );
 
   dontPatchELF = true;
 
