From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lon: install shell completions
Date: Mon, 28 Dec 2026 15:49:39 +0000
Message-ID: <608547.patch.93da97f475a8@nixpkgs.nixlore.dev>
In-Reply-To: <608547@nixpkgs.nixlore.dev>
References: <608547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608547/commits/93da97f475a86e7a741605409b73e145374bafc1
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lon/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/lo/lon/package.nix b/pkgs/by-name/lo/lon/package.nix
index b8476063fa66..26862d3d001a 100644
--- a/pkgs/by-name/lo/lon/package.nix
+++ b/pkgs/by-name/lo/lon/package.nix
@@ -11,6 +11,7 @@
   nix,
   nix-update-script,
   versionCheckHook,
+  installShellFiles,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -30,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     makeBinaryWrapper
+    installShellFiles
     pkg-config
   ];
 
@@ -42,6 +44,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
         gitMinimal
       ]
     }
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd lon \
+      --bash <(COMPLETE=bash $out/bin/lon) \
+      --fish <(COMPLETE=fish $out/bin/lon) \
+      --zsh <(COMPLETE=zsh $out/bin/lon)
   '';
 
   nativeCheckInputs = [
