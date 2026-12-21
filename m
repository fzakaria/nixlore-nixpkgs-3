From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mat2: fix broken build
Date: Mon, 21 Dec 2026 04:42:17 +0000
Message-ID: <605339.patch.0489fb24551b@nixpkgs.nixlore.dev>
In-Reply-To: <605339@nixpkgs.nixlore.dev>
References: <605339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605339/commits/0489fb24551b01cd72c9e81578f6fcc0a40650a9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dadc8afbb276d0392e8933f67f885c540f953c6e)
---
 pkgs/development/python-modules/mat2/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
index f1a165d94cb6..f9a1d753893b 100644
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
+      hash = "sha256-+YXmPvQIazuHIiDIQYYEZTURBJSM6e7zVElFUZT9WOs=";
+    })
   ];
 
   postPatch = ''
