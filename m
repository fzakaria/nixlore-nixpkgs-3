From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.roku: drop
Date: Fri, 25 Dec 2026 01:11:50 +0000
Message-ID: <607097.patch.5137f08fd797@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/5137f08fd797fcabfd046bcf9dd23d542dc565f0
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/roku/default.nix           | 35 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/roku/default.nix

diff --git a/pkgs/development/python-modules/roku/default.nix b/pkgs/development/python-modules/roku/default.nix
deleted file mode 100644
index c8be8c74ae0e..000000000000
--- a/pkgs/development/python-modules/roku/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-  requests,
-  pytest,
-  flask,
-}:
-
-buildPythonPackage rec {
-  version = "4.1";
-  format = "setuptools";
-  pname = "roku";
-
-  src = fetchFromGitHub {
-    owner = "jcarbaugh";
-    repo = "python-roku";
-    rev = "v${version}";
-    hash = "sha256-R318J3uVL3HHLn/pkhplp2pmg0gME551kO9QKmcquCY=";
-  };
-
-  propagatedBuildInputs = [ requests ];
-
-  nativeCheckInputs = [
-    pytest
-    flask
-  ];
-  pythonImportsCheck = [ "roku" ];
-
-  meta = {
-    description = "Screw remotes. Control your Roku with Python";
-    homepage = "https://github.com/jcarbaugh/python-roku";
-    license = lib.licenses.bsd3;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 6fcea2b1e865..83c987c58adf 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -837,6 +837,7 @@ mapAliases {
   rjpl = throw "'rjpl' was removed because Home Assistant now uses 'pyrejseplan'"; # added 2026-12-24
   rki-covid-parser = throw "rki-covid-parser has been removed because it is unmaintained and broken"; # added 2025-09-20
   robotframework-tools = throw "'robotframework-tools' has been removed because it is unmaintained"; # Added 2026-01-19
+  roku = throw "'roku' was removed because Home Assistant now uses 'rokuecp'"; # added 2026-12-24
   roman-numerals-py = roman-numerals; # added 2025-12-03
   ROPGadget = throw "'ROPGadget' has been renamed to/replaced by 'ropgadget'"; # Converted to throw 2025-10-29
   rtslib = throw "'rtslib' has been renamed to/replaced by 'rtslib-fb'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f805de8a4389..181149c58bcc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18684,8 +18684,6 @@ self: super: with self; {
 
   rocksdict = callPackage ../development/python-modules/rocksdict { inherit (pkgs) zstd; };
 
-  roku = callPackage ../development/python-modules/roku { };
-
   rokuecp = callPackage ../development/python-modules/rokuecp { };
 
   rollbar = callPackage ../development/python-modules/rollbar { };
