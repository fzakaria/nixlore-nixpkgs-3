From: "Username404-59" <w.iron.zombie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcc_update: 9.6.2 -> 13.0.4
Date: Tue, 29 Dec 2026 00:03:25 +0000
Message-ID: <608738.patch.76dc6d649e31@nixpkgs.nixlore.dev>
In-Reply-To: <608738@nixpkgs.nixlore.dev>
References: <608738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608738/commits/76dc6d649e313b2e93663e094e42ab6319269b21
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcc/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kc/kcc/package.nix b/pkgs/by-name/kc/kcc/package.nix
index 6d6e38a787b0..1f50bbfb05c3 100644
--- a/pkgs/by-name/kc/kcc/package.nix
+++ b/pkgs/by-name/kc/kcc/package.nix
@@ -15,14 +15,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "kcc";
-  version = "9.6.2";
+  version = "13.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ciromattia";
     repo = "kcc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Yix0uqSHeWcNw9r0SOhYqTw8A/fTUh3HAOnbgNaQndY=";
+    hash = "sha256-gkEsfOLWMdxItBNS7tEXCwb2jYzShMsJArS7Pdk0ybo=";
   };
 
   nativeBuildInputs = [
@@ -52,6 +52,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     numpy
   ];
 
+  pythonRelaxDeps = [
+    "pymupdf" # Fixes an error about pymupdf-light
+  ];
+
   # Note: python scripts wouldn't get wrapped anyway, but let's be explicit about it
   dontWrapQtApps = true;
 
