From: "Uzlkav" <177883133+Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanata: 1.12.0 -> 1.13.0
Date: Fri, 18 Dec 2026 20:10:38 +0000
Message-ID: <604380.patch.7c39418608ee@nixpkgs.nixlore.dev>
In-Reply-To: <604380@nixpkgs.nixlore.dev>
References: <604380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604380/commits/7c39418608eefa6eb64ff8e2fff944367fa86977
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanata/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix
index ce66da16921d..a659cd75410c 100644
--- a/pkgs/by-name/ka/kanata/package.nix
+++ b/pkgs/by-name/ka/kanata/package.nix
@@ -7,6 +7,8 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update,
+  pkg-config,
+  libudev-zero,
   yq,
   curl,
   jq,
@@ -16,18 +18,24 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kanata";
-  version = "1.12.0";
+  version = "1.13.0";
 
   src = fetchFromGitHub {
     owner = "jtroo";
     repo = "kanata";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-WjdmjgEMoo3QNqT4yWxaKOkfuRLdNg4Im+V1Hy5vWgY=";
+    hash = "sha256-EelkEZvYIWoQLivSsRomWCiWzigsIbjQvyxsfv4/jqA=";
   };
 
-  cargoHash = "sha256-4UBN4I35ZPPPL68LxxPna9Fs9sATCiwoTbWgHYwqOjs=";
+  cargoHash = "sha256-lQEOCTg4vJULNAUEB+Ab/ghtoAEAaxZtKXRNlcjzlL8=";
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+  env.PKG_CONFIG_PATH = "${libudev-zero}/lib/pkgconfig";
+
+  nativeBuildInputs = [
+    pkg-config
+    libudev-zero
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (writeShellScriptBin "sw_vers" ''
       echo 'ProductVersion: ${stdenv.hostPlatform.darwinMinVersion}'
     '')
