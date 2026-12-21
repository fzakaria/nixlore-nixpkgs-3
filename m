From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.python3-xcaplib: 2.0.2-unstable-2026-07-09 -> 2.0.3
Date: Mon, 21 Dec 2026 09:03:05 +0000
Message-ID: <605391.patch.1568bd032c83@nixpkgs.nixlore.dev>
In-Reply-To: <605391@nixpkgs.nixlore.dev>
References: <605391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605391/commits/1568bd032c8371254e65d5bd08b1e1bd181d5e48
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python3-xcaplib/default.nix     | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/python3-xcaplib/default.nix b/pkgs/development/python-modules/python3-xcaplib/default.nix
index 8abdf07b6f90..a25fbbd25075 100644
--- a/pkgs/development/python-modules/python3-xcaplib/default.nix
+++ b/pkgs/development/python-modules/python3-xcaplib/default.nix
@@ -6,20 +6,18 @@
   lxml,
   twisted,
   python3-application,
-  unstableGitUpdater,
 }:
 
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "python3-xcaplib";
-  # latest commit is needed for python 3.13 compat.
-  version = "2.0.2-unstable-2026-07-09";
+  version = "2.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "python3-xcaplib";
-    rev = "73cc7f405f2a10fd113b5cbbc80e4b3fc5537236";
-    hash = "sha256-67go56VUKbZOyaofpurfN50acpzBrzzmjrGqh7mUKZg=";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-WsZaih+Bv3TlwodQjadoAFpx1/GqHL+qbVqt/L0FbHg=";
   };
 
   build-system = [
@@ -37,8 +35,6 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "xcaplib" ];
 
-  passthru.updateScript = unstableGitUpdater { };
-
   meta = {
     description = "XCAP (RFC4825) client library";
     homepage = "https://github.com/AGProjects/python3-xcaplib";
@@ -47,4 +43,4 @@ buildPythonPackage {
     maintainers = [ lib.maintainers.ethancedwards8 ];
     mainProgram = "xcapclient3";
   };
-}
+})
