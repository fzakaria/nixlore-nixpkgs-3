From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_voxtype:_1.1.1_=E2=86=92_2.0.0?=
Date: Fri, 01 Jan 2027 09:46:50 +0000
Message-ID: <610094.patch.f50dc77592ef@nixpkgs.nixlore.dev>
In-Reply-To: <610094@nixpkgs.nixlore.dev>
References: <610094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610094/commits/f50dc77592efc78a14e0066791cdfcc7fa7c9b70
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voxtype/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
index 1a0a0edc8c75..76728d021aa8 100644
--- a/pkgs/by-name/vo/voxtype/package.nix
+++ b/pkgs/by-name/vo/voxtype/package.nix
@@ -59,7 +59,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "voxtype";
-  version = "1.1.1";
+  version = "2.0.0";
 
   __structuredAttrs = true;
 
@@ -67,7 +67,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "peteonrails";
     repo = "voxtype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7Djbq7nUIqL3afCEYKnPWtRnx4jXBvhY4iA1m/4w8Ak=";
+    hash = "sha256-vcouq6Pn7h8YIc4PUkT3AI8Uj2WoRON2jiHPVuAgb50=";
   };
 
   # The lock file pins openvino-genai to a git fork whose openvino-sys crate
@@ -75,8 +75,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # copy. The fork only matters for the openvino-whisper feature, which is not
   # built here, so resolve it from crates.io instead.
   cargoPatches = [ ./openvino-genai-from-crates-io.patch ];
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail \
+        'openvino-genai = { git = "https://github.com/voxtype/openvino-rs", branch = "whisper-pipeline-with-properties" }' \
+        ""
+  '';
 
-  cargoHash = "sha256-/3EINM6XjftYdi8B2/WQ+62vhOC/wX4x156IjXLmNv8=";
+  cargoHash = "sha256-QWAW6EjcW8ZzVow+cVkDk/Lcw1VrcI7LMGhTYCuA+3Y=";
 
   buildFeatures =
     [ ]
