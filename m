From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pysfcgal: 2.3.0 -> 2.3.1
Date: Wed, 30 Dec 2026 17:01:24 +0000
Message-ID: <609502.patch.dc7a2e5894f6@nixpkgs.nixlore.dev>
In-Reply-To: <609502@nixpkgs.nixlore.dev>
References: <609502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609502/commits/dc7a2e5894f611e271b2b16729475d9e4727bfbf
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/pysfcgal/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysfcgal/default.nix b/pkgs/development/python-modules/pysfcgal/default.nix
index 36220f9755b8..1a62663055c9 100644
--- a/pkgs/development/python-modules/pysfcgal/default.nix
+++ b/pkgs/development/python-modules/pysfcgal/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysfcgal";
-  version = "2.3.0";
+  version = "2.3.1";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "sfcgal";
     repo = "pysfcgal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-43+AFnXL5fTmLJBlkJrBC87xY5WRYwwwNJgRGfQqB3Y=";
+    hash = "sha256-xop+4D6bz1jXrCYiVHJckWlnsMMRHElAAZFI1a4927Y=";
   };
 
   patches = [
@@ -45,6 +45,12 @@ buildPythonPackage (finalAttrs: {
       url = "https://gitlab.com/sfcgal/pysfcgal/-/commit/faae666b60e1cb03f3533d89d9c30cc8cf92b14a.patch";
       hash = "sha256-tPxVRXAouUbgwLTfZlBp0IaLdJDbzHb+Bu5bS4sJz7I=";
     })
+    # Fix skillion roof and straight skeleton extrusion tests for SFCGAL 2.3.1
+    # https://gitlab.com/sfcgal/pysfcgal/-/merge_requests/269
+    (fetchpatch {
+      url = "https://gitlab.com/sfcgal/pysfcgal/-/commit/070a6f0ecb06b33af46da1668de1ffc62aabbe05.patch";
+      hash = "sha256-rqhL7XqeIYYDmOqq2AyvBeQqjyq6PgDpLVBjd9qxbdI=";
+    })
   ];
 
   buildInputs = [
