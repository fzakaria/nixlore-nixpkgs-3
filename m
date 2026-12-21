From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.django-minify-html: 1.14.0 -> 1.15.1
Date: Mon, 21 Dec 2026 21:33:39 +0000
Message-ID: <605723.patch.ad2e63d16ac1@nixpkgs.nixlore.dev>
In-Reply-To: <605723@nixpkgs.nixlore.dev>
References: <605723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605723/commits/ad2e63d16ac130c32060df3609764f0f3f9bafc8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221213339.sLJtnuQr9hIBmNXDsTD7kbRAKuL2_XswRLW0h-00B9Y@z>

https://github.com/adamchainz/django-minify-html/blob/refs/tags/1.15.1/CHANGELOG.rst
---
 .../python-modules/django-minify-html/default.nix   | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-minify-html/default.nix b/pkgs/development/python-modules/django-minify-html/default.nix
index f8dff2911d45..6353a19d3ac3 100644
--- a/pkgs/development/python-modules/django-minify-html/default.nix
+++ b/pkgs/development/python-modules/django-minify-html/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  setuptools,
+  uv-build,
 
   # dependencies
   asgiref,
@@ -18,18 +18,23 @@
 
 buildPythonPackage rec {
   pname = "django-minify-html";
-  version = "1.14.0";
+  version = "1.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adamchainz";
     repo = "django-minify-html";
     tag = version;
-    hash = "sha256-mTFHIZo1E9+d7bOfelFCUZRt5eEo6w+xKB5qf9jc8hY=";
+    hash = "sha256-w2kZSpoO7XpAP+ghZPelNaNxlvLWni72D0TJCDNOJO8=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv-build>=0.12.1,<0.13" uv-build
+  '';
+
   build-system = [
-    setuptools
+    uv-build
   ];
 
   dependencies = [
