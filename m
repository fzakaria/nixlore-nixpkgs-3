From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildPythonPackage: Respect noThrowOnBrokenOrUnfree
Date: Wed, 13 May 2015 11:57:40 +0000
Message-ID: <7830.patch.b0fd0bbdacb9@nixpkgs.nixlore.dev>
In-Reply-To: <7830@nixpkgs.nixlore.dev>
References: <7830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7830/commits/b0fd0bbdacb90d042bba852fd47647e1e8a700e0
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/generic/default.nix           | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
index b962e9f84727..c63818002b5b 100644
--- a/pkgs/development/python-modules/generic/default.nix
+++ b/pkgs/development/python-modules/generic/default.nix
@@ -3,9 +3,17 @@
    (http://pypi.python.org/pypi/setuptools/), which represents a large
    number of Python packages nowadays.  */
 
-{ python, setuptools, unzip, wrapPython, lib, recursivePthLoader, distutils-cfg }:
-
-{ name
+{ python
+, setuptools
+, unzip
+, wrapPython
+, lib
+, recursivePthLoader
+, distutils-cfg
+, config
+}: let
+  noThrowOnDisabled = config.noThrowOnBrokenOrUnfree or false || builtins.getEnv "NIXPKGS_NO_THROW_ON_BROKEN_OR_UNFREE" == "1";
+in { name
 
 # by default prefix `name` e.g. "python3.3-${name}"
 , namePrefix ? python.libPrefix + "-"
@@ -51,7 +59,7 @@
 
 
 # Keep extra attributes from `attrs`, e.g., `patchPhase', etc.
-if disabled then throw "${name} not supported for interpreter ${python.executable}" else python.stdenv.mkDerivation (attrs // {
+if disabled && !noThrowOnDisabled then throw "${name} not supported for interpreter ${python.executable}" else assert !disabled; python.stdenv.mkDerivation (attrs // {
   inherit doCheck;
 
   name = namePrefix + name;
