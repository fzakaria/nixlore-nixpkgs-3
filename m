From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.miniupnpc: drop
Date: Fri, 25 Dec 2026 01:11:15 +0000
Message-ID: <607097.patch.1272c449af02@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/1272c449af021fed03876f14ba42e2000825945f
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/miniupnpc/default.nix      | 36 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/miniupnpc/default.nix

diff --git a/pkgs/development/python-modules/miniupnpc/default.nix b/pkgs/development/python-modules/miniupnpc/default.nix
deleted file mode 100644
index 3b7f3b08a6d7..000000000000
--- a/pkgs/development/python-modules/miniupnpc/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  cctools,
-  which,
-}:
-
-buildPythonPackage rec {
-  pname = "miniupnpc";
-  version = "2.3.3";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-7l6Vffgo0vocw2TmDFg9EEOREIiPCGyRggcclqN0sq0=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    cctools
-    which
-  ];
-
-  meta = {
-    description = "MiniUPnP client";
-    homepage = "http://miniupnp.free.fr/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ peterhoeg ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4de42c561fee..2ed8bd6c6be5 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -504,6 +504,7 @@ mapAliases {
   meteoalertapi = throw "'meteoalertapi' was removed because Home Assistant now uses 'meteoalarmapi'"; # added 2026-12-24
   mindsdb-evaluator = throw "'mindsdb-evaluator' has been removed as it was unmaintained upstream"; # added 2026-11-02
   minikerberos-bad = throw "'minikerberos-bad' has been renamed to/replaced by 'kerbad'"; # added 2025-11-06
+  miniupnpc = throw "'miniupnpc' was removed because Home Assistant now uses 'async-upnp-client'"; # added 2026-12-24
   mir_eval = throw "'mir_eval' has been renamed to/replaced by 'mir-eval'"; # Converted to throw 2025-10-29
   mistune_2_0 = throw "'mistune_2_0' has been renamed to/replaced by 'mistune'"; # Converted to throw 2025-10-29
   mkdocs-awesome-pages-plugin = throw "'mkdocs-awesome-pages-plugin' has been renamed to/replaced by 'mkdocs-awesome-nav'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 717bae7bb8c7..5e3c83143daa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11116,8 +11116,6 @@ self: super: with self; {
 
   minisbd = callPackage ../development/python-modules/minisbd { };
 
-  miniupnpc = callPackage ../development/python-modules/miniupnpc { };
-
   mintotp = callPackage ../development/python-modules/mintotp { };
 
   mip = callPackage ../development/python-modules/mip { };
