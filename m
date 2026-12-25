From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] python3Packages.rjpl: drop
Date: Fri, 25 Dec 2026 01:11:49 +0000
Message-ID: <607097.patch.f89acd472074@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/f89acd47207433f3f60d8cdfeead809f49a75439
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rjpl/default.nix           | 31 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/development/python-modules/rjpl/default.nix

diff --git a/pkgs/development/python-modules/rjpl/default.nix b/pkgs/development/python-modules/rjpl/default.nix
deleted file mode 100644
index 9c7c58856a4c..000000000000
--- a/pkgs/development/python-modules/rjpl/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  requests,
-  fetchPypi,
-}:
-
-buildPythonPackage rec {
-  pname = "rjpl";
-  version = "0.3.6";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-GLNIpZuM3yuCnPyjBa8KjdaL5cFK8InluuY+LTCrimc=";
-  };
-
-  propagatedBuildInputs = [ requests ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "rjpl" ];
-
-  meta = {
-    description = "Library for interacting with the Rejseplanen API";
-    homepage = "https://github.com/tomatpasser/python-rejseplanen";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 407a4c14234f..6fcea2b1e865 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -834,6 +834,7 @@ mapAliases {
   retinaface = retina-face; # Added 2026-08-13
   retry_decorator = throw "'retry_decorator' has been renamed to/replaced by 'retry-decorator'"; # Converted to throw 2025-10-29
   retworkx = throw "'retworkx' has been renamed to/replaced by 'rustworkx'"; # Converted to throw 2025-10-29
+  rjpl = throw "'rjpl' was removed because Home Assistant now uses 'pyrejseplan'"; # added 2026-12-24
   rki-covid-parser = throw "rki-covid-parser has been removed because it is unmaintained and broken"; # added 2025-09-20
   robotframework-tools = throw "'robotframework-tools' has been removed because it is unmaintained"; # Added 2026-01-19
   roman-numerals-py = roman-numerals; # added 2025-12-03
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fc9052277594..f805de8a4389 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18608,8 +18608,6 @@ self: super: with self; {
 
   rivet = toPythonModule (pkgs.rivet.override { python3 = python; });
 
-  rjpl = callPackage ../development/python-modules/rjpl { };
-
   rjsmin = callPackage ../development/python-modules/rjsmin { };
 
   rkm-codes = callPackage ../development/python-modules/rkm-codes { };
