From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.testcontainers: 4.15.0 -> 4.16.0
Date: Wed, 23 Dec 2026 20:45:25 +0000
Message-ID: <606631.patch.3215f4d714d6@nixpkgs.nixlore.dev>
In-Reply-To: <606631@nixpkgs.nixlore.dev>
References: <606631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606631/commits/3215f4d714d63f4dd4d86bafb3f74c7488c71c30
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/testcontainers/testcontainers-python/compare/testcontainers-v4.15.0...testcontainers-v4.16.0

Changelog: https://github.com/testcontainers/testcontainers-python/releases/tag/testcontainers-v4.16.0
---
 .../python-modules/testcontainers/default.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/testcontainers/default.nix b/pkgs/development/python-modules/testcontainers/default.nix
index 1a6eaef54b2a..3e782318d31e 100644
--- a/pkgs/development/python-modules/testcontainers/default.nix
+++ b/pkgs/development/python-modules/testcontainers/default.nix
@@ -16,19 +16,28 @@
 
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
 
-  postPatch = ''
-    echo "${finalAttrs.version}" > VERSION
-  '';
+  postPatch =
+    # This upper bound only works around Twine <7 lacking Metadata-Version 2.5 support
+    # https://github.com/testcontainers/testcontainers-python/pull/1095
+    ''
+      substituteInPlace pyproject.toml \
+        --replace-fail \
+          "hatchling>=1.26,<1.32" \
+          "hatchling"
+    ''
+    + ''
+      echo "${finalAttrs.version}" > VERSION
+    '';
 
   build-system = [ hatchling ];
 
