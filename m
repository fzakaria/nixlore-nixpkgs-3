From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.arch: 8.0.0 -> 9.0.0
Date: Thu, 31 Dec 2026 14:07:15 +0000
Message-ID: <609841.patch.92941e21afe0@nixpkgs.nixlore.dev>
In-Reply-To: <609841@nixpkgs.nixlore.dev>
References: <609841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609841/commits/92941e21afe0ae66184121586ab4baa04c9b7428
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arch/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/arch/default.nix b/pkgs/development/python-modules/arch/default.nix
index 2d2608b54777..cec10be4671f 100644
--- a/pkgs/development/python-modules/arch/default.nix
+++ b/pkgs/development/python-modules/arch/default.nix
@@ -22,20 +22,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arch";
-  version = "8.0.0";
+  version = "9.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bashtage";
     repo = "arch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qw8sSgsMu6YTiQlzsrePnDKkFBtrxD9RK6ZZE5jFeX0=";
+    hash = "sha256-sMB/lcjqol3gjpaDuXAbCBQMUfKW/fhk280VBxeBofo=";
   };
 
   # nixpkgs ships setuptools-scm 10, upstream pins <10
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail '"setuptools_scm>=9.2.0,<10"' '"setuptools_scm"'
+      --replace-fail '"setuptools-scm>=9.2.0,<10"' '"setuptools_scm"'
   '';
 
   build-system = [
