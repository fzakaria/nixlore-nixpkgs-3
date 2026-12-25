From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3Packages.pynello: drop
Date: Fri, 25 Dec 2026 01:11:32 +0000
Message-ID: <607097.patch.39956d6e65f1@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/39956d6e65f16a08498304c9c83ea46488e08939
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pynello/default.nix        | 40 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pynello/default.nix

diff --git a/pkgs/development/python-modules/pynello/default.nix b/pkgs/development/python-modules/pynello/default.nix
deleted file mode 100644
index 62ba307a0cf2..000000000000
--- a/pkgs/development/python-modules/pynello/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  python-dateutil,
-  requests,
-  requests-oauthlib,
-}:
-
-buildPythonPackage rec {
-  pname = "pynello";
-  version = "2.0.3";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "pschmitt";
-    repo = "pynello";
-    rev = version;
-    hash = "sha256-sUy37sEPEMyFYFVBzFVdcg31nZAyC+Ricm4LqxmjuQQ=";
-  };
-
-  propagatedBuildInputs = [
-    python-dateutil
-    requests
-    requests-oauthlib
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "pynello" ];
-
-  meta = {
-    description = "Python library for nello.io intercoms";
-    mainProgram = "nello";
-    homepage = "https://github.com/pschmitt/pynello";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1fe4410093da..8f738660694b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -689,6 +689,7 @@ mapAliases {
   pymyq = throw "'pymyq' has been renamed to/replaced by 'python-myq'"; # Converted to throw 2025-10-29
   pymystem3 = throw "'pymystem3' has been removed because it is broken and unmaintained"; # Added 2026-04-19
   pynanoleaf = throw "'pynanoleaf' was removed because Home Assistant now uses 'aionanoleaf2'"; # added 2026-12-24
+  pynello = throw "'pynello' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   pynotifier = py-notifier; # Added 2026-07-27
   pynslookup = throw "'pynslookup' has been renamed to 'nslookup'"; # Added 2026-08-10
   pyobject = throw "'pyobject' has been removed because it was only supporting python 2"; # Added 2026-01-24
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 479f026016ee..107c6ed045f8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15912,8 +15912,6 @@ self: super: with self; {
 
   pynecil = callPackage ../development/python-modules/pynecil { };
 
-  pynello = callPackage ../development/python-modules/pynello { };
-
   pynentry = callPackage ../development/python-modules/pynentry { };
 
   pynest2d = callPackage ../development/python-modules/pynest2d { };
