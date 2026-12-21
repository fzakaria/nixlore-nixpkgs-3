From: "KeksNino" <KeksNino@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] equibop: 3.3.4 -> 3.3.8
Date: Mon, 21 Dec 2026 16:21:02 +0000
Message-ID: <605605.patch.5512986df0e5@nixpkgs.nixlore.dev>
In-Reply-To: <605605@nixpkgs.nixlore.dev>
References: <605605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605605/commits/5512986df0e568a7d89e872412e9e5f18787a4a0
X-GitHub-Login: KeksNino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eq/equibop/node-modules.nix | 4 ++--
 pkgs/by-name/eq/equibop/package.nix      | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/eq/equibop/node-modules.nix b/pkgs/by-name/eq/equibop/node-modules.nix
index 4ae1a5fb6218..940486fc9b74 100644
--- a/pkgs/by-name/eq/equibop/node-modules.nix
+++ b/pkgs/by-name/eq/equibop/node-modules.nix
@@ -50,8 +50,8 @@ stdenvNoCC.mkDerivation {
 
   outputHash =
     {
-      x86_64-linux = "sha256-Gtsy22jI9y6a8NB/bRR4j1z1PwFlfJPzIPznr7fLb8M=";
-      aarch64-linux = "sha256-LCmlxa6SZwex33c0zjR+cIIp2HdyHNtpZHoAfFKaR+Y=";
+      x86_64-linux = "sha256-M6q5NJQHkwcWcHzRR/aCZzC1C2UaRw4NiWtAeLVQ/r0=";
+      aarch64-linux = "sha256-JOhPu+tPnhzvS3rpdf2e9Sg/7R5JBkB7L3flP8D+tw4=";
     }
     .${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
index e64619970c1b..edc3222d5b72 100644
--- a/pkgs/by-name/eq/equibop/package.nix
+++ b/pkgs/by-name/eq/equibop/package.nix
@@ -22,13 +22,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "equibop";
-  version = "3.3.4";
+  version = "3.3.8";
 
   src = fetchFromGitHub {
     owner = "Equicord";
     repo = "Equibop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wsaVqBYETYFTsG78UInY5Z6VvUr8RLWMC8/eW8lTldY=";
+    hash = "sha256-Hq0masJZ96bm1LMMw/AfdxfEUa1g1DILBUeVQ3Wx/As=";
   };
 
   postPatch = ''
