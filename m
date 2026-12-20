From: "generalized abstract nonsense" <funsafemath@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vhost-device-sound: 0.2.0 -> 0.4.0
Date: Sun, 20 Dec 2026 02:35:14 +0000
Message-ID: <604912.patch.3fbce2d0056b@nixpkgs.nixlore.dev>
In-Reply-To: <604912@nixpkgs.nixlore.dev>
References: <604912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604912/commits/3fbce2d0056be82bb9312ea7f2dc328c257ea1b9
X-GitHub-Login: funsafemath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vh/vhost-device-sound/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vh/vhost-device-sound/package.nix b/pkgs/by-name/vh/vhost-device-sound/package.nix
index 3d1f78dcca43..6725c338f152 100644
--- a/pkgs/by-name/vh/vhost-device-sound/package.nix
+++ b/pkgs/by-name/vh/vhost-device-sound/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vhost-device-sound";
-  version = "0.2.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "rust-vmm";
     repo = "vhost-device";
     tag = "vhost-device-sound-v${finalAttrs.version}";
-    hash = "sha256-MJRjnJewT1kyy37QzjJ0OToEwdZMZkKxtbyGees/vYU=";
+    hash = "sha256-9eLjjMwiLPCEXoOVqKs0pbvbJ8Isdx0GjquRaNq4LaM=";
   };
 
-  cargoHash = "sha256-PXJZouhPeylpqX/FLY7pmX+eV+IanRqHSwaJriXFhw8=";
+  cargoHash = "sha256-tNnet/2c84SOCNsF8wQ0SqazsL4XI6g0C3RGIuI2qvg=";
 
   nativeBuildInputs = [
     pkg-config
@@ -29,6 +29,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pipewire
   ];
 
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "alsa-backend"
+    "pw-backend"
+  ];
+
   cargoBuildFlags = [
     "--package"
     "vhost-device-sound"
