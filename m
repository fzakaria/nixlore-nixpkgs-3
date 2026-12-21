From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] fluux-messenger: 0.19.0 -> 0.19.1
Date: Mon, 21 Dec 2026 21:34:55 +0000
Message-ID: <605724.patch.6dca5be845eb@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/6dca5be845eb6384faedddb0f486823772c5ac8b
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluux-messenger/package.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fl/fluux-messenger/package.nix b/pkgs/by-name/fl/fluux-messenger/package.nix
index a703e4d4f63b..23626d97347a 100644
--- a/pkgs/by-name/fl/fluux-messenger/package.nix
+++ b/pkgs/by-name/fl/fluux-messenger/package.nix
@@ -21,7 +21,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluux-messenger";
-  version = "0.19.0";
+  version = "0.19.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -29,13 +29,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "processone";
     repo = "fluux-messenger";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FcyOi22qcU+AKw4vxJdrViJyNGvP3hMzEu72VmQdJsU=";
+    hash = "sha256-zGAIeGSgk+5mAN7vFx3SQoFF/6/OGBRZ7SMpnUSSc3s=";
   };
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-fYbsrAj+LJuMtmRXwdIS4iVq8AaEYlsaOtjxAAmba+I=";
+    hash = "sha256-AhrmOrP83ml978aIvqjPj8GWVj68Pvj+3gubk/WD/Y4=";
   };
 
   cargoRoot = "apps/fluux/src-tauri";
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "run('/usr/bin/xcrun', ['lipo'," "run('lipo', ["
   '';
 
-  cargoHash = "sha256-iO0hqemknilF2z0dlnYu4QDOfPzFN9t/9QmCeMyIzWQ=";
+  cargoHash = "sha256-w4VY8Bt9Ln3a3+v5ALWE/34KxsTEGujijlyKRfs9gcc=";
 
   nativeBuildInputs = [
     cargo-tauri.hook
@@ -72,22 +72,28 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxscrnsaver
   ];
 
-  nativeCheckInputs = [ cacert ];
-
   # libayatana-appindicator is not in the RUNPATH by default
   runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [ libayatana-appindicator ];
 
   tauriBuildFlags = [ "--no-sign" ];
 
+  nativeCheckInputs = [ cacert ];
+
   # setting buildAndTestSubdir from the beginning interferes with buildPhase
   preCheck = "export buildAndTestSubdir=${finalAttrs.cargoRoot}";
+
+  checkFlags = [
+    # developer only use tests that invoke git
+    "--skip=refreshes_the_commit"
+  ];
+
   # tauriInstallHook only works when we are in cargoRoot
   preInstall = "pushd $buildAndTestSubdir";
   postInstall = ''
     popd
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm644 packaging/flatpak/net.processone.fluux.metainfo.xml -t $out/share/metainfo
+    install -Dm644 packaging/flatpak/net.process_one.fluux.metainfo.xml -t $out/share/metainfo
   '';
 
   # Stripping the Share Extension executable invalidates its bundle signature.
