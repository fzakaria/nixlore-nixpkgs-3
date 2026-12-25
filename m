From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3Packages.asterisk-mbox: drop
Date: Fri, 25 Dec 2026 01:10:44 +0000
Message-ID: <607097.patch.2d3ffe39411f@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/2d3ffe39411f6306ca0429b7fa709527311b1e19
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asterisk-mbox/default.nix  | 45 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/development/python-modules/asterisk-mbox/default.nix

diff --git a/pkgs/development/python-modules/asterisk-mbox/default.nix b/pkgs/development/python-modules/asterisk-mbox/default.nix
deleted file mode 100644
index a198e68d2118..000000000000
--- a/pkgs/development/python-modules/asterisk-mbox/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  fetchpatch2,
-  setuptools,
-  packaging,
-}:
-
-buildPythonPackage rec {
-  pname = "asterisk-mbox";
-  version = "0.5.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "asterisk_mbox";
-    inherit version;
-    hash = "sha256-BiT5q4XOnE1DZV+GU+hTn6EMgbYP17lLGhXc4wbCCIg=";
-  };
-
-  patches = [
-    # https://github.com/PhracturedBlue/asterisk_mbox/pull/1
-    (fetchpatch2 {
-      name = "distutils-deprecated.patch";
-      url = "https://github.com/PhracturedBlue/asterisk_mbox/commit/bab84525306a0c41aadd3aab4ebba7c062253d07.patch";
-      hash = "sha256-2j7jIl3Ydn2dHJhEzu/77Zkxhw58NIebgULifpTVidY=";
-    })
-  ];
-
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [ packaging ];
-
-  # no tests implemented
-  doCheck = false;
-
-  pythonImportsCheck = [ "asterisk_mbox" ];
-
-  meta = {
-    description = "Client side of a client/server to interact with Asterisk voicemail mailboxes";
-    homepage = "https://github.com/PhracturedBlue/asterisk_mbox";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5a55717b0c03..3442e94bef41 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -122,6 +122,7 @@ mapAliases {
   aspell-python = aspell-python-py3; # added 2026-06-18
   aspy-refactor-imports = throw "'aspy-refactor-imports' has been renamed to/replaced by 'classify-imports'"; # Added 2026-05-22
   aspy-yaml = throw "'aspy-yaml' has been removed because the upstream repository was archived in 2020"; # Added 2026-06-04
+  asterisk-mbox = throw "'asterisk-mbox' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   astropy-extension-helpers = extension-helpers; # Added 2025-10-15
   asyauth-bad = throw "'asyauth-bad' has been renamed to/replaced by 'badauth'"; # added 2025-11-06
   async-dns = throw "'async-dns' has been removed as it was unmaintained upstream"; # Added 2026-03-23
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c50b2379f5a4..b0d69f129e68 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1447,8 +1447,6 @@ self: super: with self; {
 
   ast-serialize = callPackage ../development/python-modules/ast-serialize { };
 
-  asterisk-mbox = callPackage ../development/python-modules/asterisk-mbox { };
-
   asteroid-filterbanks = callPackage ../development/python-modules/asteroid-filterbanks { };
 
   asteval = callPackage ../development/python-modules/asteval { };
