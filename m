From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.clint: drop
Date: Wed, 14 Aug 2024 04:17:54 +0000
Message-ID: <334535.patch.96bf17fd3276@nixpkgs.nixlore.dev>
In-Reply-To: <334535@nixpkgs.nixlore.dev>
References: <334535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334535/commits/96bf17fd327677774dbabd5ee6c69d128bb1b687
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clint/default.nix          | 34 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/development/python-modules/clint/default.nix

diff --git a/pkgs/development/python-modules/clint/default.nix b/pkgs/development/python-modules/clint/default.nix
deleted file mode 100644
index e95c6f26c397..000000000000
--- a/pkgs/development/python-modules/clint/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  pytestCheckHook,
-  args,
-}:
-
-buildPythonPackage rec {
-  pname = "clint";
-  version = "0.5.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-BSJMMrEHVWPQsW0AFfqvnaQ6ohTkohQOUfCHieekxao=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ args ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "clint" ];
-
-  meta = {
-    homepage = "https://github.com/kennethreitz/clint";
-    description = "Python Command Line Interface Tools";
-    license = lib.licenses.isc;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index cbea43fce52a..6efaf24b90cc 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -179,6 +179,7 @@ mapAliases {
   class-doc = throw "'class-doc' has been removed as its no longer used and no longer updated '"; # Added 2026-11-18
   class-registry = throw "'class-registry' has been renamed to/replaced by 'phx-class-registry'"; # Converted to throw 2025-10-29
   cmd2_4 = cmd2; # added 2026-11-14
+  clint = throw "'clint' has been removed as the upstream repository was archived in 2024"; # added 2026-06-31
   ColanderAlchemy = throw "'ColanderAlchemy' has been renamed to/replaced by 'colanderalchemy'"; # Converted to throw 2025-10-29
   command_runner = throw "'command_runner' has been renamed to/replaced by 'command-runner'"; # Converted to throw 2025-10-29
   commitizen = throw "commitizen has been promoted to a top-level attribute name: `pkgs.commitizen`"; # added 2025-09-14
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02eb2203c948..b58d06d1be6b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3349,8 +3349,6 @@ self: super: with self; {
     }
   );
 
-  clint = callPackage ../development/python-modules/clint { };
-
   clintermission = callPackage ../development/python-modules/clintermission { };
 
   clip = callPackage ../development/python-modules/clip { };
