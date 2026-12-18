From: "Uzlkav" <177883133+Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanata: 1.12.0 -> 1.13.0
Date: Fri, 18 Dec 2026 20:10:38 +0000
Message-ID: <604380.patch.da5e36f7d30d@nixpkgs.nixlore.dev>
In-Reply-To: <604380@nixpkgs.nixlore.dev>
References: <604380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604380/commits/da5e36f7d30d4982dea3dac128f9d151e267a110
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218201038.c3iLtefVzmdGBPu2P8ZcNeijWwVBrMvwGoqT0XPrco4@z>

---
 pkgs/by-name/ka/kanata/package.nix | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix
index ce66da16921d..6e59511cb6e8 100644
--- a/pkgs/by-name/ka/kanata/package.nix
+++ b/pkgs/by-name/ka/kanata/package.nix
@@ -7,6 +7,8 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update,
+  pkg-config,
+  udev,
   yq,
   curl,
   jq,
@@ -16,21 +18,29 @@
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
-    (writeShellScriptBin "sw_vers" ''
-      echo 'ProductVersion: ${stdenv.hostPlatform.darwinMinVersion}'
-    '')
+  nativeBuildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      pkg-config
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      (writeShellScriptBin "sw_vers" ''
+        echo 'ProductVersion: ${stdenv.hostPlatform.darwinMinVersion}'
+      '')
+    ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    udev
   ];
 
   buildFeatures = lib.optional withCmd "cmd";
