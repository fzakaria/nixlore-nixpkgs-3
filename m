From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mat2: fix broken build
Date: Thu, 17 Dec 2026 17:29:15 +0000
Message-ID: <603855.patch.0b5676eaa0d7@nixpkgs.nixlore.dev>
In-Reply-To: <603855@nixpkgs.nixlore.dev>
References: <603855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603855/commits/0b5676eaa0d7a31243d8fafa4762118bf78af633
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mat2/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
index f1a165d94cb6..cf9b0da5ed46 100644
--- a/pkgs/development/python-modules/mat2/default.nix
+++ b/pkgs/development/python-modules/mat2/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   pytestCheckHook,
   fetchFromGitHub,
+  fetchpatch,
   replaceVars,
   exiftool,
   ffmpeg_8,
@@ -48,6 +49,11 @@ buildPythonPackage (finalAttrs: {
     ./executable-name.patch
     # hardcode path to mat2 executable
     ./tests.patch
+    # https://github.com/jvoisin/mat2/commit/4d2ec1523b058629a2b95fac9468d1218d7f7799
+    (fetchpatch {
+      url = "https://github.com/jvoisin/mat2/commit/4d2ec1523b058629a2b95fac9468d1218d7f7799.patch";
+      hash = "sha256-0TBhEOcE/BCtr457dKCNOTGK1kNlRSKlST4qWL+ZB3M=";
+    })
   ];
 
   postPatch = ''
