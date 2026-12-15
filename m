From: "Vladyslav M." <dywedir@gra.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] broot: 1.61.0 -> 1.63.0
Date: Tue, 15 Dec 2026 09:21:06 +0000
Message-ID: <602704.patch.823b048325ec@nixpkgs.nixlore.dev>
In-Reply-To: <602704@nixpkgs.nixlore.dev>
References: <602704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602704/commits/823b048325ec64f3e1eaa3162af552f0bfd4dbc2
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Canop/broot/releases/tag/v1.63.0

Add writableTmpDirAsHomeHook to nativeCheckInputs: the new
tilde_tokens test expands `~` only when $HOME exists, which
/homeless-shelter does not.
---
 pkgs/by-name/br/broot/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/broot/package.nix b/pkgs/by-name/br/broot/package.nix
index 9980ebd6db12..8d4ce1332e80 100644
--- a/pkgs/by-name/br/broot/package.nix
+++ b/pkgs/by-name/br/broot/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   libgit2,
   zlib,
+  writableTmpDirAsHomeHook,
   buildPackages,
   versionCheckHook,
   nix-update-script,
@@ -16,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "broot";
-  version = "1.61.0";
+  version = "1.63.0";
 
   src = fetchFromGitHub {
     owner = "Canop";
     repo = "broot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RZc2ZCXXvjc+AmLu6TzHNX4UvmL4U/Ds7kP+OfXHfaU=";
+    hash = "sha256-2fwZV2dxcsSon8jBEKSTXbYlsio4Zz1/JahfYwK2CDE=";
   };
 
-  cargoHash = "sha256-Bci3ITSD2PFzZ50Ej6tedGBkopYDcQ4Yj8EuZFhIObo=";
+  cargoHash = "sha256-s9RsLVDBgnzlkUSKhCjXoqWBNuwzunh/hpHVtE1koG0=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -44,6 +45,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "#version" "${finalAttrs.version}"
   '';
 
+  # tilde_tokens test expands `~` only when $HOME exists
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   postInstall =
     lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
       # Install shell function for bash.
