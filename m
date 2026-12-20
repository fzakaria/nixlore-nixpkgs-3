From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pillow-heif: 1.8.1 -> 1.9.0
Date: Sun, 20 Dec 2026 19:25:59 +0000
Message-ID: <605176.patch.85b6bb1dea52@nixpkgs.nixlore.dev>
In-Reply-To: <605176@nixpkgs.nixlore.dev>
References: <605176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605176/commits/85b6bb1dea526d84eb3e3c9da385e7b8a4cda65a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 36083be1c42ebdbd2117f68f4b65ccdde0d7e1bd.

(cherry picked from commit 0565829f3628b8072daa05f7479276f89c17f03f)
---
 .../python-modules/pillow-heif/default.nix     | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pillow-heif/default.nix b/pkgs/development/python-modules/pillow-heif/default.nix
index 767d34a721c4..6b3cd56fd357 100644
--- a/pkgs/development/python-modules/pillow-heif/default.nix
+++ b/pkgs/development/python-modules/pillow-heif/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   cmake,
@@ -28,29 +27,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pillow-heif";
-  version = "1.8.1";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bigcat88";
     repo = "pillow_heif";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UO8FlVPlxBAM/8kM9jh+GTCsqLSRSsrEpFdxIG/AxMA=";
+    hash = "sha256-2UrxNbJ9P3bm1LVzfE6sErOBh2k37SjQdNfd2+OPYjE=";
   };
 
-  patches = [
-    # fix compatibility with libheif 1.23.7
-    (fetchpatch {
-      url = "https://github.com/bigcat88/pillow_heif/commit/558ee2bfbe85a64b4371bcc1bc067883c5f9573d.diff";
-      excludes = [
-        "CHANGELOG.md"
-        "LICENSES_bundled.txt"
-        "libheif/*"
-      ];
-      hash = "sha256-ToIAnz4PH87gyIBTnB57n3hA9BZXxtw0tS9mW4LUAGA=";
-    })
-  ];
-
   postPatch = ''
     sed -i '/addopts/d' pyproject.toml
     substituteInPlace setup.py \
