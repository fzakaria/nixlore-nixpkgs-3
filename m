From: "Vladyslav M." <dywedir@gra.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] broot: 1.61.0 -> 1.63.0
Date: Tue, 15 Dec 2026 09:21:06 +0000
Message-ID: <602704.patch.1fb31e31cf65@nixpkgs.nixlore.dev>
In-Reply-To: <602704@nixpkgs.nixlore.dev>
References: <602704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602704/commits/1fb31e31cf651dd401d318577c8401c6789af5f4
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Canop/broot/releases/tag/v1.63.0

Set HOME to a temporary directory in preCheck: the new tilde_tokens
test expands `~` only when $HOME exists, which /homeless-shelter
does not.
---
 pkgs/by-name/br/broot/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/broot/package.nix b/pkgs/by-name/br/broot/package.nix
index 9980ebd6db12..597c9acd5a08 100644
--- a/pkgs/by-name/br/broot/package.nix
+++ b/pkgs/by-name/br/broot/package.nix
@@ -16,16 +16,16 @@
 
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
@@ -44,6 +44,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail "#version" "${finalAttrs.version}"
   '';
 
+  preCheck = ''
+    # tilde_tokens test expands `~` only when $HOME exists
+    export HOME=$(mktemp -d)
+  '';
+
   postInstall =
     lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
       # Install shell function for bash.
