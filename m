From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python3Packages.nanoleaf: drop
Date: Fri, 25 Dec 2026 01:11:16 +0000
Message-ID: <607097.patch.621378aec397@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/621378aec3970a251ab92c694978b5c763d88e23
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nanoleaf/default.nix       | 41 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/development/python-modules/nanoleaf/default.nix

diff --git a/pkgs/development/python-modules/nanoleaf/default.nix b/pkgs/development/python-modules/nanoleaf/default.nix
deleted file mode 100644
index abec7296539e..000000000000
--- a/pkgs/development/python-modules/nanoleaf/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  requests,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "nanoleaf";
-  version = "0.4.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-GmnwW/IleBlvsGj1YwSPZrOho9uVlWeNzpZX6VbstZ0=";
-  };
-
-  prePatch = ''
-    sed -i '/^gitVersion =/d' setup.py
-    substituteInPlace setup.py \
-      --replace-fail 'gitVersion' '"${version}"'
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [ requests ];
-
-  # Module has no test
-  doCheck = false;
-
-  pythonImportsCheck = [ "nanoleaf" ];
-
-  meta = {
-    description = "Module for interacting with Nanoleaf Aurora lighting";
-    homepage = "https://github.com/software-2/nanoleaf";
-    changelog = "https://github.com/software-2/nanoleaf/releases/tag/${version}";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 2ed8bd6c6be5..f742174eb32e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -527,6 +527,7 @@ mapAliases {
   mypermobil = throw "'mypermobil' was removed because Home Assistant dropped the integration"; # added 2026-08-05
   mysql-connector = mysql-connector-python; # added 2026-06-21
   myst-docutils = warnAlias "'myst-docutils' has been removed as it was identical to 'myst-parser'" myst-parser;
+  nanoleaf = throw "'nanoleaf' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   nanomsg-python = warnAlias "'nanomsg-python' has been renamed to 'nanomsg'" nanomsg; # added 2026-11-25
   napari-npe2 = warnAlias "napari-npe2 has been renamed to 'npe2'" npe2; # added 2026-07-28
   net2grid = throw "'net2grid' has been renamed to/replaced by 'gridnet'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5e3c83143daa..f82865e21548 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12099,8 +12099,6 @@ self: super: with self; {
 
   nanoid = callPackage ../development/python-modules/nanoid { };
 
-  nanoleaf = callPackage ../development/python-modules/nanoleaf { };
-
   nanomsg = callPackage ../development/python-modules/nanomsg {
     inherit (pkgs) nanomsg;
   };
