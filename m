From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supervisord: 0.7.6 -> 0.7.7
Date: Thu, 24 Dec 2026 18:10:28 +0000
Message-ID: <606986.patch.9c884b122d66@nixpkgs.nixlore.dev>
In-Reply-To: <606986@nixpkgs.nixlore.dev>
References: <606986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606986/commits/9c884b122d662054f74faa340ed977fbe1ab4eba
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supervisord/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/su/supervisord/package.nix b/pkgs/by-name/su/supervisord/package.nix
index 28bf79c8ffb6..371468424f89 100644
--- a/pkgs/by-name/su/supervisord/package.nix
+++ b/pkgs/by-name/su/supervisord/package.nix
@@ -6,26 +6,24 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "supervisord";
-  version = "0.7.6";
+  version = "0.7.7";
 
   src = fetchFromGitHub {
     owner = "ochinchina";
     repo = "supervisord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l0cbkrX5Mj92IZCEeirySrvyUOvRWNJaC4W0EYBqWP0=";
+    hash = "sha256-edB/1/wWfWbDDqdhHItlzyetMTnVx9RXTVOhCXQqQ/M=";
   };
 
   __structuredAttrs = true;
 
   proxyVendor = true;
-  vendorHash = "sha256-r1almxcbVR8J49+wtgiT/DE5HUkwUl3PFusAMnjsG3c=";
+  vendorHash = "sha256-zZVl2vsXpjcrxkio09FEa9JjHxP4Qrc3EUmTFdH+2K0=";
 
   preBuild = "go mod tidy";
   subPackages = [ "." ];
 
-  # Currently broken due to version mismatch
-  # <https://github.com/ochinchina/supervisord/issues/447>
-  doInstallCheck = false;
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
 
