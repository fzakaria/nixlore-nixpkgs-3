From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.mako: 1.4.1 -> 1.4.3 (#569074)
Date: Thu, 24 Dec 2026 09:42:10 +0000
Message-ID: <606832.patch.e40453cc229a@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/e40453cc229a2e04a6225b117bb6b692eb88e854
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094210.CMQz9_Iu4ZzIGL9QryxMHbnFLot5GIUYYZQZoatmXec@z>

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit b84044a76de646eb7ac496b2cd907ed4aff4cdbe)
---
 .../python-modules/mako/default.nix           | 22 +++----------------
 1 file changed, 3 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/mako/default.nix b/pkgs/development/python-modules/mako/default.nix
index 2aaa2aa96fee..e7da494b4c44 100644
--- a/pkgs/development/python-modules/mako/default.nix
+++ b/pkgs/development/python-modules/mako/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   isPyPy,
 
   # build-system
@@ -23,25 +22,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mako";
-  version = "1.4.1";
+  version = "1.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sqlalchemy";
     repo = "mako";
     tag = "rel_${lib.replaceString "." "_" finalAttrs.version}";
-    hash = "sha256-vVjCn1UaxflEiWp1GRra1aU7GUVGDvIgRXt5E4+lESU=";
+    hash = "sha256-Up7i/jR4r0k2MQiAeoX5FWJpqfHv2PC4cgn+7KisJnI=";
   };
 
-  patches = [
-    # https://github.com/sqlalchemy/mako/issues/440
-    (fetchpatch2 {
-      name = "pygments-2.21.0-compat.patch";
-      url = "https://github.com/sqlalchemy/mako/commit/411b4ac6cf054e61a8fb44c236990fda1e41ade4.patch?full_index=1";
-      hash = "sha256-dQk3Qmi42rwX6ZTYXycict21ZcRJC4dPQaSTg8Vjzug=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail 'tag-build = "dev"' ""
@@ -64,13 +54,7 @@ buildPythonPackage (finalAttrs: {
 
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
-  disabledTests = [
-    # AssertionError
-    "test_py_utf8_html_error_template"
-    "test_utf8_format_exceptions_pygments"
-    "test_custom_tback"
-  ]
-  ++ lib.optionals isPyPy [
+  disabledTests = lib.optionals isPyPy [
     # https://github.com/sqlalchemy/mako/issues/315
     "test_alternating_file_names"
     # https://github.com/sqlalchemy/mako/issues/238
