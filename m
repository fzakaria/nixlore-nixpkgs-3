From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] entangled: 2.4.3 -> 2.10.0
Date: Tue, 22 Dec 2026 00:07:52 +0000
Message-ID: <605776.patch.78e0aef47299@nixpkgs.nixlore.dev>
In-Reply-To: <605776@nixpkgs.nixlore.dev>
References: <605776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605776/commits/78e0aef4729962da6f4e7ced608d30da4a16820f
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/entangled/entangled.py/releases/tag/v2.10.0
Assisted-by: Antigravity (Gemini Neon)
---
 pkgs/by-name/en/entangled/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/en/entangled/package.nix b/pkgs/by-name/en/entangled/package.nix
index a8d59f8c1e61..1eaf1d1f6ec7 100644
--- a/pkgs/by-name/en/entangled/package.nix
+++ b/pkgs/by-name/en/entangled/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "entangled";
-  version = "2.4.3";
+  version = "2.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "entangled";
     repo = "entangled.py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ORUjjoxHRseupuB7K/BO8xBEgn3hTbkGuUp2VTP6PLs=";
+    hash = "sha256-6dp6I2oEG52u0AeDaaZrmxxnLHm5BqMs1r/6dowUnDU=";
   };
 
   build-system = [ python3Packages.hatchling ];
@@ -41,12 +41,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     git
   ];
 
-  pythonRelaxDeps = [
-    "filelock"
-    "rich"
-    "tomlkit"
-  ];
-
   meta = {
     description = "Python port of Entangled";
     homepage = "https://github.com/entangled/entangled.py";
