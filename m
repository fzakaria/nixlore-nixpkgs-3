From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapfast: 0.22.1 -> 0.23.0
Date: Tue, 29 Dec 2026 15:15:43 +0000
Message-ID: <608968.patch.eadce9e283a6@nixpkgs.nixlore.dev>
In-Reply-To: <608968@nixpkgs.nixlore.dev>
References: <608968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608968/commits/eadce9e283a6098467ae2426da6261eb44c32193
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muntasir Mahmud <muntasir.joypurhat@gmail.com>
---
 pkgs/by-name/za/zapfast/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zapfast/package.nix b/pkgs/by-name/za/zapfast/package.nix
index c88f2a3f23a8..a64d1e31a0ef 100644
--- a/pkgs/by-name/za/zapfast/package.nix
+++ b/pkgs/by-name/za/zapfast/package.nix
@@ -38,7 +38,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zapfast";
-  version = "0.22.1";
+  version = "0.23.0";
 
   __structuredAttrs = true;
 
@@ -46,10 +46,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "crmne";
     repo = "zapfast";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GA9QSy29+A/u3WLThqxdho9PXUhh98iuIBEv6TYP+KE=";
+    hash = "sha256-oUB3L4yrrJ993sN0a3VMqZ0oYh3xzbSAb6cisDtLH00=";
   };
 
-  cargoHash = "sha256-EzY1wE6pRH1Q18vw0F4s/UGsnZ7m6qHSEsWxtMhZZKg=";
+  cargoHash = "sha256-gHyB9t8kIpOZhspygapiU6zXVmTkeXEEpaZHrc2EFCg=";
 
   nativeBuildInputs = [
     pkg-config
@@ -85,6 +85,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # skips "--test" "macos_menu", AppKit menus test fails in build sandbox
   ];
 
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # The sandbox prevents spawning /usr/bin/xattr.
+    "--skip=downloaded::tests::a_marked_picture_carries_the_mark_and_still_opens"
+  ];
+
   postFixup =
     lib.optionalString stdenv.hostPlatform.isLinux ''
       wrapProgram $out/bin/zapfast \
