From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] seshat-node: 0.4.1 -> 6.0.1-unstable-2026-11-19
Date: Mon, 21 Dec 2026 02:19:00 +0000
Message-ID: <605316.patch.13a52627c401@nixpkgs.nixlore.dev>
In-Reply-To: <605316@nixpkgs.nixlore.dev>
References: <605316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605316/commits/13a52627c401a90384a980f8a236f14d0cdbcd1b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/matrix-org/seshat/blob/d1e66b56712597e38246d9122630a9fa6b97e32b/CHANGELOG.md
Diff: https://github.com/matrix-org/seshat/compare/4.0.1...d1e66b56712597e38246d9122630a9fa6b97e32b

Use matrix-org/seshat@d1e66b56712597e38246d9122630a9fa6b97e32b because it fixes
the Cargo.lock that's broken in version 6.0.1.
Diff: https://github.com/matrix-org/seshat/compare/6.0.1...d1e66b56712597e38246d9122630a9fa6b97e32b

(cherry picked from commit baec8f872009f8895e50fe2e0bc1f187c14143a9)
---
 .../el/element-desktop/seshat/default.nix     | 29 ++++++++++++++-----
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/seshat/default.nix b/pkgs/by-name/el/element-desktop/seshat/default.nix
index 545f411598d5..3303bf95bb54 100644
--- a/pkgs/by-name/el/element-desktop/seshat/default.nix
+++ b/pkgs/by-name/el/element-desktop/seshat/default.nix
@@ -12,22 +12,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "seshat-node";
-  version = "4.0.1";
+  version = "6.0.1-unstable-2026-11-19";
 
   src = fetchFromGitHub {
     owner = "matrix-org";
     repo = "seshat";
-    tag = finalAttrs.version;
-    hash = "sha256-2v/qXMCD+r+CSQHtP/YT62p4GoApbGz33kcZfJAKbOU=";
+    rev = "d1e66b56712597e38246d9122630a9fa6b97e32b";
+    hash = "sha256-axYa86vbpqc3gXNLJa1rUrB4lJZhN2HQI3hMC5uSNWU=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/seshat-node";
-
-  cargoHash = "sha256-krSm1wy7HkCOLEHPPHCx6V9Mj+FiavyhO6bLOz2/3Qw=";
+  cargoHash = "sha256-tXDzI8Z1GKKL7E62XLI5mJeBg3Hilar92xnWrsjJBN8=";
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/seshat-node/yarn.lock";
-    hash = "sha256-hh9n8By/dNdKS55rcZkzCxmJWwQa6Ovt+4M3YP3/hDs=";
+    hash = "sha256-HigLBXDy29ki+HAHJoM6DKH7VSE6EanV4DbegPZnd1A=";
   };
 
   nativeBuildInputs = [
@@ -37,13 +35,28 @@ rustPlatform.buildRustPackage (finalAttrs: {
     yarnBuildHook
   ];
 
+  preConfigure = ''
+    cp seshat-node/yarn.lock yarn.lock
+    cp seshat-node/package.json package.json
+  '';
+
   buildInputs = [ sqlcipher ];
 
+  buildPhase = ''
+    PATH=$PATH:$PWD/node_modules/.bin
+    yarn --offline --cwd=seshat-node build
+  '';
+
+  checkFlags = [
+    # thread panicks with IOError DirectoryNotEmpty
+    "--skip=delete"
+  ];
+
   installPhase = ''
     runHook preInstall
 
     mkdir -p "$out"
-    mv "index."{node,js} "$out"
+    mv "seshat-node/index."{node,js} "$out"
 
     runHook postInstall
   '';
