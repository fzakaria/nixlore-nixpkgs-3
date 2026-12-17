From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zope-cachedescriptors: 6.0 -> 6.1
Date: Thu, 17 Dec 2026 23:25:13 +0000
Message-ID: <603993.patch.4006847ac620@nixpkgs.nixlore.dev>
In-Reply-To: <603993@nixpkgs.nixlore.dev>
References: <603993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603993/commits/4006847ac6209ce017a09b30767c62bf37e2ac40
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zopefoundation/zope.cachedescriptors/compare/6.0...6.1

Changelog: https://github.com/zopefoundation/zope.cachedescriptors/blob/6.1/CHANGES.rst
---
 .../python-modules/zope-cachedescriptors/default.nix        | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zope-cachedescriptors/default.nix b/pkgs/development/python-modules/zope-cachedescriptors/default.nix
index d78bf62bb4e4..0351d24f5040 100644
--- a/pkgs/development/python-modules/zope-cachedescriptors/default.nix
+++ b/pkgs/development/python-modules/zope-cachedescriptors/default.nix
@@ -8,19 +8,19 @@
 
 buildPythonPackage rec {
   pname = "zope-cachedescriptors";
-  version = "6.0";
+  version = "6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zopefoundation";
     repo = "zope.cachedescriptors";
     tag = version;
-    hash = "sha256-PlezUzuO4P/BOVT6Ll8dYIKssC/glmVd8SCM0afgNC0=";
+    hash = "sha256-Onmx8tX2AkLRjXxw+/oOtvg9OEn0rAcRZww+syLk1Qk=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools ==" "setuptools >="
+      --replace-fail "setuptools >= 78.1.1,< 82" "setuptools"
   '';
 
   build-system = [ setuptools ];
