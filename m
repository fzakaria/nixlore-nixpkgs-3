From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zc-lockfile: 4.0 -> 4.1
Date: Thu, 31 Dec 2026 03:04:03 +0000
Message-ID: <609690.patch.56a12adf2988@nixpkgs.nixlore.dev>
In-Reply-To: <609690@nixpkgs.nixlore.dev>
References: <609690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609690/commits/56a12adf2988e673528dd4fb20b348058ae8c26d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zopefoundation/zc.lockfile/compare/4.0...4.1

Changelog: https://github.com/zopefoundation/zc.lockfile/blob/4.1/CHANGES.rst
---
 pkgs/development/python-modules/zc-lockfile/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/zc-lockfile/default.nix b/pkgs/development/python-modules/zc-lockfile/default.nix
index aec617d98153..fc2f3ba25660 100644
--- a/pkgs/development/python-modules/zc-lockfile/default.nix
+++ b/pkgs/development/python-modules/zc-lockfile/default.nix
@@ -9,20 +9,17 @@
 
 buildPythonPackage rec {
   pname = "zc-lockfile";
-  version = "4.0";
+  version = "4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zc.lockfile";
     tag = version;
-    hash = "sha256-74FE2KEf4RpE8Kum1zW3M7f5/pZujaZFGo6TJjqfMyw=";
+    hash = "sha256-cENCPzkqUvKoERBqlUXKuKcww8Z50B82miaJScKlyNg=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools ==" "setuptools >="
-  '';
+  pythonRelaxBuildSystem = [ "setuptools" ];
 
   build-system = [ setuptools ];
 
