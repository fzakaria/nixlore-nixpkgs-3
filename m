From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] userborn: 1.0.1 -> 1.1.0
Date: Sun, 27 Dec 2026 23:59:13 +0000
Message-ID: <608279.patch.12297d506b8d@nixpkgs.nixlore.dev>
In-Reply-To: <608279@nixpkgs.nixlore.dev>
References: <608279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608279/commits/12297d506b8deaed444a9dc7f3a0975844d855cb
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/userborn.nix | 9 +++++++++
 pkgs/by-name/us/userborn/package.nix       | 6 +++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index 74ea7ea3c79b..d28261d9c604 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -12,6 +12,15 @@ let
   userCfg = config.users;
 
   userbornConfig = {
+    normalUidRange = {
+      min = config.security.loginDefs.settings.UID_MIN;
+      max = config.security.loginDefs.settings.UID_MAX;
+    };
+    normalGidRange = {
+      min = config.security.loginDefs.settings.GID_MIN;
+      max = config.security.loginDefs.settings.GID_MAX;
+    };
+
     groups = lib.mapAttrsToList (username: opts: {
       inherit (opts) name gid members;
     }) config.users.groups;
diff --git a/pkgs/by-name/us/userborn/package.nix b/pkgs/by-name/us/userborn/package.nix
index c321ea96e984..9784979c4a0f 100644
--- a/pkgs/by-name/us/userborn/package.nix
+++ b/pkgs/by-name/us/userborn/package.nix
@@ -9,18 +9,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "userborn";
-  version = "1.0.1";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "nikstur";
     repo = "userborn";
     tag = finalAttrs.version;
-    hash = "sha256-YUJY5Ss29joSkBztf6r7DwSci/hTBYgmN1qkJRfhHAo=";
+    hash = "sha256-dVjwgR2AKUreZTHzCc5plbS2OwhGEjL6kcRxg77ovu0=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/rust/userborn";
 
-  cargoHash = "sha256-U9RZQ9MabWJEWzMrsmEoIoEUUkFVT7igUBPalXnFeRU=";
+  cargoHash = "sha256-IhOravVoNSmUjRRBMZODzx48eZVg7ReAqQjEqxaNCn0=";
 
   nativeBuildInputs = [ rustPlatform.bindgenHook ];
 
