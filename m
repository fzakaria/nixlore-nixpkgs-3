From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cryptography: 50.0.2 -> 51.0.1
Date: Sun, 13 Dec 2026 21:59:18 +0000
Message-ID: <602068.patch.c754edb641d1@nixpkgs.nixlore.dev>
In-Reply-To: <602068@nixpkgs.nixlore.dev>
References: <602068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602068/commits/c754edb641d15ef7a0f4aeefe8599f337f3fd869
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyca/cryptography/compare/50.0.2...51.0.1

Changelog: https://cryptography.io/en/latest/changelog/#v51-0-1
---
 pkgs/development/python-modules/cryptography/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index 275e5446b0ed..62e28260880e 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -21,19 +21,19 @@
 
 buildPythonPackage rec {
   pname = "cryptography";
-  version = "50.0.2";
+  version = "51.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyca";
     repo = "cryptography";
     tag = version;
-    hash = "sha256-FbJ3dCur3P7tf6Y617KuX0Gp9ptIlxIlZ7C9GYCoCe0=";
+    hash = "sha256-NEh34HBwPTOPZ5mZIS0Z846oeIOuUApioP3GYpr1p3s=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-OUfcs3MIoEwUx1BQV1ZYnAx9IDEbQUWEaeddwK0LLmQ=";
+    hash = "sha256-+yTF8NYIBZzeQY2DdHeQWKLHNGq3y0ZpZGStXvfzKI4=";
   };
 
   postPatch = ''
