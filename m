From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] openlogi: add libraries to the agent executable
Date: Sat, 21 Nov 2026 12:32:56 +0000
Message-ID: <591265.patch.348fcc5068d9@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/348fcc5068d98c7eafc6f189be98a25435b8e2f8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openlogi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
index b4d94d81eacd..f99b47ca43b6 100644
--- a/pkgs/by-name/op/openlogi/package.nix
+++ b/pkgs/by-name/op/openlogi/package.nix
@@ -205,7 +205,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # GPUI (Blade) dlopen()s its Vulkan/Wayland/GL backends at runtime, so they
   # are invisible to the linker and must be on the wrapper's search path.
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    for program in openlogi-desktop openlogi-overlay; do
+    for program in openlogi-agent openlogi-desktop openlogi-overlay; do
       wrapProgram "$out/bin/$program" \
         --suffix LD_LIBRARY_PATH : "${
           lib.makeLibraryPath [
