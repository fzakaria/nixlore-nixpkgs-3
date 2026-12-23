From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.testcontainers: 4.15.0 -> 4.16.0
Date: Wed, 23 Dec 2026 20:45:25 +0000
Message-ID: <606631.patch.885bec22a473@nixpkgs.nixlore.dev>
In-Reply-To: <606631@nixpkgs.nixlore.dev>
References: <606631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606631/commits/885bec22a473bcddfe8267cf1fcdc3532b6b92df
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/testcontainers/testcontainers-python/compare/testcontainers-v4.15.0...testcontainers-v4.16.0

Changelog: https://github.com/testcontainers/testcontainers-python/releases/tag/testcontainers-v4.16.0
---
 .../python-modules/testcontainers/default.nix            | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/testcontainers/default.nix b/pkgs/development/python-modules/testcontainers/default.nix
index 1a6eaef54b2a..f7fe595eaa16 100644
--- a/pkgs/development/python-modules/testcontainers/default.nix
+++ b/pkgs/development/python-modules/testcontainers/default.nix
@@ -16,17 +16,22 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "testcontainers";
-  version = "4.15.0";
+  version = "4.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "testcontainers";
     repo = "testcontainers-python";
     tag = "testcontainers-v${finalAttrs.version}";
-    hash = "sha256-QJf7a7eA+UlxE6trO54APaEQdPqCkU8g5wJ0MbsuBkk=";
+    hash = "sha256-89D8h/X/AcltBvvdHfSq7dA6eLqIYeY8+o5XstwiIfI=";
   };
 
   postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        "hatchling>=1.26,<1.32" \
+        "hatchling"
+
     echo "${finalAttrs.version}" > VERSION
   '';
 
