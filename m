From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-id: 3.2.0 -> 3.3.0
Date: Wed, 23 Dec 2026 07:55:39 +0000
Message-ID: <606309.patch.532fd6939eaa@nixpkgs.nixlore.dev>
In-Reply-To: <606309@nixpkgs.nixlore.dev>
References: <606309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606309/commits/532fd6939eaa027de767d8228ca36957fa2b75ca
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocket-id/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index 91585aa19083..1afbc751360b 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -14,18 +14,21 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pocket-id";
-  version = "3.2.0";
+  version = "3.3.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pocket-id";
     repo = "pocket-id";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yOCAb7bWNqfNTLtPEGZEN5Ul50SPbgPkHmOVpKbImAQ=";
+    hash = "sha256-MnPGHA2r0hifMYyAj2LlxpD7sQFH0qXLlYfhSDROr+g=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
 
-  vendorHash = "sha256-6YJ0K5KQ+k6WOs5eBBSFRiHdwtp1Z7aJmfA79vmWdxI=";
+  vendorHash = "sha256-MfydEzjaIE3rJqMdesSoHb8lxBrSeHndI+Jt+mf4+xg=";
+
+  subPackages = [ "cmd" ];
 
   env.CGO_ENABLED = 0;
   ldflags = [
@@ -37,6 +40,10 @@ buildGoModule (finalAttrs: {
     cp -r ${finalAttrs.frontend}/lib/pocket-id-frontend/dist frontend/dist
   '';
 
+  preCheck = ''
+    unset subPackages
+  '';
+
   checkFlags = [
     "-tags=unit"
   ];
@@ -70,7 +77,7 @@ buildGoModule (finalAttrs: {
       inherit (finalAttrs) pname version src;
       pnpm = pnpm_12;
       fetcherVersion = 5;
-      hash = "sha256-T5qyPwyJAksGtwfD2s+WflDPcTHbKmERT02MG3MUuOU=";
+      hash = "sha256-zfqQ2ZG5qeV6i61FNauwB5k+4OdTkmxm13lPDv256k8=";
     };
 
     env.BUILD_OUTPUT_PATH = "dist";
