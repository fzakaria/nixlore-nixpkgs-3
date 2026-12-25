From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3Packages.fitbit: drop
Date: Fri, 25 Dec 2026 01:11:01 +0000
Message-ID: <607097.patch.adf5b2b41b9a@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/adf5b2b41b9ad9a0e83c2fdc92a45f5493df9e39
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fitbit/default.nix         | 50 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/development/python-modules/fitbit/default.nix

diff --git a/pkgs/development/python-modules/fitbit/default.nix b/pkgs/development/python-modules/fitbit/default.nix
deleted file mode 100644
index cddc6e7fc978..000000000000
--- a/pkgs/development/python-modules/fitbit/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  freezegun,
-  mock,
-  pytestCheckHook,
-  python-dateutil,
-  requests-mock,
-  requests-oauthlib,
-}:
-
-buildPythonPackage rec {
-  pname = "fitbit";
-  version = "0.3.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "orcasgit";
-    repo = "python-fitbit";
-    rev = version;
-    hash = "sha256-1u3h47lRBrJ7EUWBl5+RLGW4KHHqXqqrXbboZdy7VPA=";
-  };
-
-  postPatch = ''
-    substituteInPlace fitbit_tests/test_api.py \
-      --replace-fail assertRaisesRegexp assertRaisesRegex
-  '';
-
-  propagatedBuildInputs = [
-    python-dateutil
-    requests-oauthlib
-  ];
-
-  nativeCheckInputs = [
-    freezegun
-    mock
-    pytestCheckHook
-    requests-mock
-  ];
-
-  pythonImportsCheck = [ "fitbit" ];
-
-  meta = {
-    description = "Fitbit API Python Client Implementation";
-    homepage = "https://github.com/orcasgit/python-fitbit";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 162f25b988e8..d7231c3d953a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -314,6 +314,7 @@ mapAliases {
   filesplit = throw "filesplit has been removed, since it is unmaintained"; # added 2025-08-20
   fints_4 = throw "fints_4 has been removed, migrate to fints"; # added 2026-06-04
   firetv = throw "'firetv' was removed because Home Assistant no longer uses it"; # added 2026-12-24
+  fitbit = throw "'fitbit' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   flake8-future-import = throw "'flake8-future-import' has been removed as it was unmaintained upstream"; # Added 2026-03-22
   flashinfer = warnAlias "'flashinfer' has been renamed to 'flashinfer-python'" flashinfer-python; # Added 2026-08-13
   flask-security-too = throw "'flask-security-too' has been renamed to/replaced by 'flask-security'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f80600418fab..9f3545775289 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6271,8 +6271,6 @@ self: super: with self; {
 
   fissix = callPackage ../development/python-modules/fissix { };
 
-  fitbit = callPackage ../development/python-modules/fitbit { };
-
   fitbit-web-api = callPackage ../development/python-modules/fitbit-web-api { };
 
   fitdecode = callPackage ../development/python-modules/fitdecode { };
