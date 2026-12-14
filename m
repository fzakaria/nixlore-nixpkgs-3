From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imgproxy: 3.31.3 -> 4.0.27 (#599273, #585521)
Date: Mon, 14 Dec 2026 22:10:14 +0000
Message-ID: <602512.patch.67e5632921ee@nixpkgs.nixlore.dev>
In-Reply-To: <602512@nixpkgs.nixlore.dev>
References: <602512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602512/commits/67e5632921ee90c93f095d51db48e7cd9b579f87
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/im/imgproxy/package.nix | 26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/im/imgproxy/package.nix b/pkgs/by-name/im/imgproxy/package.nix
index ae823708f76a..ee78cd50f1ff 100644
--- a/pkgs/by-name/im/imgproxy/package.nix
+++ b/pkgs/by-name/im/imgproxy/package.nix
@@ -7,22 +7,22 @@
   gobject-introspection,
   stdenv,
   libunwind,
+  nix-update-script,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "imgproxy";
-  version = "3.31.3";
+  version = "4.0.27";
 
   src = fetchFromGitHub {
     owner = "imgproxy";
     repo = "imgproxy";
-    hash = "sha256-sfxHtg6vpMuUeMA8/mh+x6Mrn3tzGYBsggAS6IhTpKo=";
+    hash = "sha256-ntusd/zzBDK/ZRBOtW15xKpe1QJAOsVEgUknIBd+77A=";
     rev = "v${finalAttrs.version}";
   };
 
-  vendorHash = "sha256-coHlsBh+ujEU9D/RloONAl+TDaxEJMdvvaNEuWe4SP8=";
-
-  __darwinAllowLocalNetworking = true;
+  vendorHash = "sha256-QULisDX3GLXmSFXElg+sJ3+tHbn0PvPkXJzClf97y+8=";
 
   nativeBuildInputs = [
     pkg-config
@@ -35,12 +35,26 @@ buildGoModule (finalAttrs: {
     export CGO_LDFLAGS_ALLOW='-(s|w)'
   '';
 
+  # The test suite needs the large testdata/test-images git submodule and compares exact
+  # pixel hashes that depend on the libvips build, which makes it too brittle to run here
+  doCheck = false;
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/imgproxy
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Fast and secure on-the-fly image processing server written in Go";
     mainProgram = "imgproxy";
     homepage = "https://imgproxy.net";
     changelog = "https://github.com/imgproxy/imgproxy/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = lib.licenses.mit;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ paluh ];
   };
 })
