From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix #16243
Date: Wed, 15 Jun 2016 12:41:38 +0000
Message-ID: <16245.patch.8edd06d61681@nixpkgs.nixlore.dev>
In-Reply-To: <16245@nixpkgs.nixlore.dev>
References: <16245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16245/commits/8edd06d61681487518d0653d4bfe7f3d74931f7e
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/generic/default.nix | 5 ++++-
 pkgs/top-level/python-packages.nix                  | 6 +++++-
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
index 7221bac320c9..38d74e082445 100644
--- a/pkgs/development/python-modules/generic/default.nix
+++ b/pkgs/development/python-modules/generic/default.nix
@@ -42,6 +42,9 @@
 # Additional flags to pass to "pip install".
 , installFlags ? []
 
+# Raise an error if two packages are installed with the same name
+, catchConflicts ? true
+
 , format ? "setup"
 
 , ... } @ attrs:
@@ -141,7 +144,7 @@ python.stdenv.mkDerivation (builtins.removeAttrs attrs ["disabled" "doCheck"] //
 
   postFixup = attrs.postFixup or ''
     wrapPythonPrograms
-
+  '' + lib.optionalString catchConflicts ''
     # check if we have two packages with the same name in closure and fail
     # this shouldn't happen, something went wrong with dependencies specs
     ${python.interpreter} ${./catch_conflicts.py}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9f8ac5677cf7..bdae9a6cfa25 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16446,7 +16446,7 @@ in modules // {
       sha256 = "0cmpsy9lr9diskkypswm9s8glgr7w3crzh1im4zqlqv7z8zv092d";
     };
 
-    # pip detects that we already have bootstrapped_pip "installed", so we need
+    # pip detects that we already have bootstrapped-pip "installed", so we need
     # to force it a little.
     installFlags = [ "--ignore-installed" ];
 
@@ -23552,6 +23552,10 @@ in modules // {
     buildInputs = with self; [ pytest pytestcov coverage ];
 
     propagatedBuildInputs = with self; [ jsonschema ];
+    # pip detects that we already have wheel "installed" in bootstrapped-pip, so we need
+    # to force it a little.
+    installFlags = [ "--ignore-installed" ];
+    catchConflicts = false;
 
     meta = {
       description = "A built-package format for Python";
