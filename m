From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3Packages.meteoalertapi: drop
Date: Fri, 25 Dec 2026 01:11:14 +0000
Message-ID: <607097.patch.99ed89ac0f07@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/99ed89ac0f0715bbc89dfa71d46b97d684a9dd26
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meteoalertapi/default.nix  | 37 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/meteoalertapi/default.nix

diff --git a/pkgs/development/python-modules/meteoalertapi/default.nix b/pkgs/development/python-modules/meteoalertapi/default.nix
deleted file mode 100644
index 946294a1c27b..000000000000
--- a/pkgs/development/python-modules/meteoalertapi/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  requests,
-  xmltodict,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "meteoalertapi";
-  version = "0.3.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "rolfberkenbosch";
-    repo = "meteoalert-api";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Imb4DVcNB3QiVSCLCI+eKpfl73aMn4NIItQVf7p0H+E=";
-  };
-
-  propagatedBuildInputs = [
-    requests
-    xmltodict
-  ];
-
-  # Tests require network access
-  doCheck = false;
-
-  pythonImportsCheck = [ "meteoalertapi" ];
-
-  meta = {
-    description = "Python wrapper for MeteoAlarm.org";
-    homepage = "https://github.com/rolfberkenbosch/meteoalert-api";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 47a49ddb77f8..4de42c561fee 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -501,6 +501,7 @@ mapAliases {
   memory_profiler = throw "'memory_profiler' has been renamed to/replaced by 'memory-profiler'"; # Converted to throw 2025-10-29
   mesa = throw "python3Packages.mesa has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-03
   mesonpep517 = throw "'mesonpep517' has been removed as it was broken and unmaintained."; # added 2025-11-08
+  meteoalertapi = throw "'meteoalertapi' was removed because Home Assistant now uses 'meteoalarmapi'"; # added 2026-12-24
   mindsdb-evaluator = throw "'mindsdb-evaluator' has been removed as it was unmaintained upstream"; # added 2026-11-02
   minikerberos-bad = throw "'minikerberos-bad' has been renamed to/replaced by 'kerbad'"; # added 2025-11-06
   mir_eval = throw "'mir_eval' has been renamed to/replaced by 'mir-eval'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a460a40a253a..717bae7bb8c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10992,8 +10992,6 @@ self: super: with self; {
 
   meteoalarmapi = callPackage ../development/python-modules/meteoalarmapi { };
 
-  meteoalertapi = callPackage ../development/python-modules/meteoalertapi { };
-
   meteocalc = callPackage ../development/python-modules/meteocalc { };
 
   meteofrance-api = callPackage ../development/python-modules/meteofrance-api { };
