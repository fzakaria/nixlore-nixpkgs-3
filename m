From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotenberg: 9.11.1 -> 9.16.0
Date: Sun, 20 Dec 2026 21:20:51 +0000
Message-ID: <605221.patch.c38bda402ac3@nixpkgs.nixlore.dev>
In-Reply-To: <605221@nixpkgs.nixlore.dev>
References: <605221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605221/commits/c38bda402ac3da503cc26c525ccefd8ea8658b4a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gotenberg/gotenberg/compare/v9.11.1...v9.16.0

Changelog: https://github.com/gotenberg/gotenberg/releases/tag/v9.16.0
(cherry picked from commit 345306a7dff90081115fc9dc7b2012b2f39bf40b)
---
 pkgs/by-name/go/gotenberg/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
index 2e8bac3865d3..c60130135cd5 100644
--- a/pkgs/by-name/go/gotenberg/package.nix
+++ b/pkgs/by-name/go/gotenberg/package.nix
@@ -18,23 +18,24 @@ let
 
   lok = buildGoModule (finalAttrs: {
     pname = "lok";
-    version = "0.0.9";
+    version = "0.0.16";
 
     src = fetchFromGitHub {
       owner = "gotenberg";
       repo = "lok";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-mVXBJEaF2oudK0l+9eKKk/1jkXw2CP1B62ye3EOJ3C4=";
+      hash = "sha256-gz5/i5KdvJolwwOauobHCKtNLRaQrZ+mfe7LRsfMGcc=";
     };
 
     patches = [ ./lok-script-xlb-writable.patch ];
 
     postPatch = ''
+      substituteInPlace go.mod --replace-fail 'go 1.27.5' 'go 1.27.4'
       substituteInPlace pkg/lok/internal/cgo/lokbridge.c \
         --replace-fail 'dlopen("libnss3.so",' 'dlopen("${lib.getLib nss}/lib/libnss3.so",'
     '';
 
-    vendorHash = "sha256-lFHOhmkkcCuh8apZZURReuYhPPSasgpyifWLDPMXIOg=";
+    vendorHash = "sha256-ZMcvoAnp/8D/YEgeDfH04IG8CcMfWG5RPHICSw5BlQg=";
 
     buildInputs = [ libreoffice-unwrapped ];
 
@@ -50,7 +51,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gotenberg";
-  version = "9.11.1";
+  version = "9.16.0";
 
   outputs = [
     "out"
@@ -61,14 +62,14 @@ buildGoModule (finalAttrs: {
     owner = "gotenberg";
     repo = "gotenberg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H3mQHTSSGQPKXO3eFtxrCtjVn3WiqH21oXCJIjYDr8Q=";
+    hash = "sha256-XKDezWpT3vi1YQ0OMZXPLJWD03PGO/2Ci80M88Pz5qg=";
   };
 
-  vendorHash = "sha256-b1fDgU89ab5RXRsbu5gDJCXEcbri3VTa+91PDcYWfz4=";
+  vendorHash = "sha256-i2iK3UWV3WeMgqODFDT9cbbmb7zD5hVFr9/LLBO83ok=";
 
   postPatch = ''
-    # github.com/gotenberg/litho explicitly requires Go 1.27.3
-    substituteInPlace go.mod --replace-fail 'go 1.27.4' 'go 1.27.3'
+    # github.com/gotenberg/litho explicitly requires Go 1.27.4
+    substituteInPlace go.mod --replace-fail 'go 1.27.5' 'go 1.27.4'
 
     find ./pkg -name '*_test.go' -exec sed -i -e 's#/tests#${finalAttrs.src}#g' {} \;
 
