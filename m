From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: 1.19.0 -> 1.19.1
Date: Mon, 14 Dec 2026 18:34:25 +0000
Message-ID: <602422.patch.ebc4f54bf16b@nixpkgs.nixlore.dev>
In-Reply-To: <602422@nixpkgs.nixlore.dev>
References: <602422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602422/commits/ebc4f54bf16b6873d0f65b2efd504b94745c1294
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend/darwin.nix  | 2 +-
 pkgs/by-name/lo/localsend/linux.nix   | 4 ++--
 pkgs/by-name/lo/localsend/package.nix | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lo/localsend/darwin.nix b/pkgs/by-name/lo/localsend/darwin.nix
index a2122935d48f..5c5804acbc92 100644
--- a/pkgs/by-name/lo/localsend/darwin.nix
+++ b/pkgs/by-name/lo/localsend/darwin.nix
@@ -19,7 +19,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/localsend/localsend/releases/download/v${finalAttrs.version}/LocalSend-${finalAttrs.version}.dmg";
-    hash = "sha256-VkV4nMl2KYuJMmfAJfCUXYZzuu07swKiAeuLlpkeQ9Q=";
+    hash = "sha256-kucL75pSFiPejiV1/i8gkucucvp8VIK4tNs85qZkm4w=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/lo/localsend/linux.nix b/pkgs/by-name/lo/localsend/linux.nix
index 77a244233e88..32d29444cb6f 100644
--- a/pkgs/by-name/lo/localsend/linux.nix
+++ b/pkgs/by-name/lo/localsend/linux.nix
@@ -32,7 +32,7 @@ flutter341.buildFlutterApplication (finalAttrs: {
     owner = "localsend";
     repo = "localsend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9HDKDdYhiDow71C3xlgkBNnTFKM18QoTa3YADh6Dz88=";
+    hash = "sha256-o46tfQ0rgdp0wU2tAosWBIuGawN/BbFCSdQAnyGi8i4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/app";
@@ -122,7 +122,7 @@ flutter341.buildFlutterApplication (finalAttrs: {
       inherit (finalAttrs) version src;
       # use the system CA trust store instead of the vendored webpki-roots
       cargoPatches = [ ./native-roots.patch ];
-      cargoHash = "sha256-rzNfQxohrM2Scws/QKsmhEAX8xb/4zrwI3rspzlpvZY=";
+      cargoHash = "sha256-B2/4m+PdwgpgzeNMh1spH6TCr0y4TrkDWhrrOmI1CBk=";
       buildAndTestSubdir = "packages/localsend_isolates/rust";
     };
     tests = { inherit (nixosTests) localsend; };
diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index d53d54caa5fc..9d603d25b0b0 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -24,7 +24,7 @@
 }:
 let
   pname = "localsend";
-  version = "1.19.0";
+  version = "1.19.1";
 
   meta = {
     description = "Open source cross-platform alternative to AirDrop";
