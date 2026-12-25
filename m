From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.firetv: drop
Date: Fri, 25 Dec 2026 01:11:00 +0000
Message-ID: <607097.patch.e43295c6bb83@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/e43295c6bb8329839235e502ee394b56a73857e4
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/firetv/default.nix         | 41 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/development/python-modules/firetv/default.nix

diff --git a/pkgs/development/python-modules/firetv/default.nix b/pkgs/development/python-modules/firetv/default.nix
deleted file mode 100644
index ab527d88019a..000000000000
--- a/pkgs/development/python-modules/firetv/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  adb-homeassistant,
-  flask,
-  pure-python-adb-homeassistant,
-  pycryptodome,
-  pyyaml,
-  rsa,
-}:
-buildPythonPackage rec {
-  pname = "firetv";
-  version = "1.0.9";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-YC3ndBHCyv+zIuT/Y/psxO65pQxfSxThOTDtfNh89RM=";
-  };
-
-  propagatedBuildInputs = [
-    adb-homeassistant
-    flask
-    pure-python-adb-homeassistant
-    pycryptodome
-    pyyaml
-    rsa
-  ];
-
-  # No Tests
-  doCheck = false;
-
-  meta = {
-    description = "Communicate with an Amazon Fire TV device via ADB over a network";
-    mainProgram = "firetv-server";
-    homepage = "https://github.com/happyleavesaoc/python-firetv/";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.makefu ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c54780bcb0f3..162f25b988e8 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -313,6 +313,7 @@ mapAliases {
   filebrowser_safe = throw "'filebrowser_safe' has been renamed to/replaced by 'filebrowser-safe'"; # Converted to throw 2025-10-29
   filesplit = throw "filesplit has been removed, since it is unmaintained"; # added 2025-08-20
   fints_4 = throw "fints_4 has been removed, migrate to fints"; # added 2026-06-04
+  firetv = throw "'firetv' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   flake8-future-import = throw "'flake8-future-import' has been removed as it was unmaintained upstream"; # Added 2026-03-22
   flashinfer = warnAlias "'flashinfer' has been renamed to 'flashinfer-python'" flashinfer-python; # Added 2026-08-13
   flask-security-too = throw "'flask-security-too' has been renamed to/replaced by 'flask-security'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ba383e1e3e14..f80600418fab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6261,8 +6261,6 @@ self: super: with self; {
 
   fireflyalgorithm = callPackage ../development/python-modules/fireflyalgorithm { };
 
-  firetv = callPackage ../development/python-modules/firetv { };
-
   fireworks-ai = callPackage ../development/python-modules/fireworks-ai { };
 
   first = callPackage ../development/python-modules/first { };
