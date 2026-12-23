From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] python3Packages.python-slugify: 8.2.4 -> 9.2.1
Date: Wed, 23 Dec 2026 16:08:13 +0000
Message-ID: <606534.patch.3a1ba1a0ea12@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534/commits/3a1ba1a0ea120401361687da644d38dae4c705df
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-slugify/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-slugify/default.nix b/pkgs/development/python-modules/python-slugify/default.nix
index ebc6ccf96c6b..683362eae453 100644
--- a/pkgs/development/python-modules/python-slugify/default.nix
+++ b/pkgs/development/python-modules/python-slugify/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "python-slugify";
-  version = "8.0.4";
+  version = "9.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "un33k";
     repo = "python-slugify";
     tag = "v${version}";
-    hash = "sha256-zReUMIkItnDot3XyYCoPUNHrrAllbClWFYcxdTy3A30=";
+    hash = "sha256-zsJy0tpTF+gBg6UQz9DXF1aAjonssiN2OOnl+dU9Q4Y=";
   };
 
   nativeBuildInputs = [ setuptools ];
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  enabledTestPaths = [ "test.py" ];
+  enabledTestPaths = [ "tests" ];
 
   pythonImportsCheck = [ "slugify" ];
 
