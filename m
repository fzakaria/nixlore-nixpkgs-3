From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino-cli: 1.6.0 -> 1.6.1
Date: Tue, 22 Dec 2026 14:59:49 +0000
Message-ID: <606001.patch.4a72709507a0@nixpkgs.nixlore.dev>
In-Reply-To: <606001@nixpkgs.nixlore.dev>
References: <606001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606001/commits/4a72709507a03008391bd9983ea0c2dca2ddd7ad
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/arduino/arduino-cli/releases/tag/v1.6.1
---
 pkgs/by-name/ar/arduino-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arduino-cli/package.nix b/pkgs/by-name/ar/arduino-cli/package.nix
index 168d0aeebafd..eff254f2cb4b 100644
--- a/pkgs/by-name/ar/arduino-cli/package.nix
+++ b/pkgs/by-name/ar/arduino-cli/package.nix
@@ -15,13 +15,13 @@ let
 
   pkg = buildGoModule (finalAttrs: {
     pname = "arduino-cli";
-    version = "1.6.0";
+    version = "1.6.1";
 
     src = fetchFromGitHub {
       owner = "arduino";
       repo = "arduino-cli";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-l7fVMI3eLWKLENKmg/2rVZboMKpOaDbuv+CQzvfsyBY=";
+      hash = "sha256-hAc4LsxpKvMYRmyEHVtPpx2QNvY4d78inPJjDCoGl0Y=";
     };
 
     nativeBuildInputs = [
@@ -34,7 +34,7 @@ let
 
     subPackages = [ "." ];
 
-    vendorHash = "sha256-JoF5ghe1MfEEdDdgmXm45S7qm2Z6P0IhkY83wzbVSTs=";
+    vendorHash = "sha256-65kfbjFW1cKN91CyGsUVM6UngJjJk12sMLmSiKbBpvQ=";
 
     postPatch =
       let
