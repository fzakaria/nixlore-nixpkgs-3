From: "lillecarl" <carl.andersson@dynamist.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nanobind_3: fix build on free-threaded Python
Date: Fri, 06 Nov 2026 12:08:50 +0000
Message-ID: <583989.patch.c6aa51d06908@nixpkgs.nixlore.dev>
In-Reply-To: <583989@nixpkgs.nixlore.dev>
References: <583989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583989/commits/c6aa51d06908b1c9c53c1d9a30b55ae70f2a11d2
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nanobind_3/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/nanobind_3/default.nix b/pkgs/development/python-modules/nanobind_3/default.nix
index d6c80c88ca3f..ef71a9598466 100644
--- a/pkgs/development/python-modules/nanobind_3/default.nix
+++ b/pkgs/development/python-modules/nanobind_3/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  isFreeThreaded,
 
   # build-system
   cmake,
@@ -48,6 +49,13 @@ buildPythonPackage (finalAttrs: {
 
   dontUseCmakeBuildDir = true;
 
+  # The cmake hook configures nanobind as the top-level project, which runs
+  # find_package(Python). FindPython refuses a free-threaded interpreter
+  # unless the fourth field (gil_disabled) of Python_FIND_ABI allows it.
+  cmakeFlags = lib.optionals isFreeThreaded [
+    (lib.cmakeFeature "Python_FIND_ABI" "ANY;ANY;ANY;ON")
+  ];
+
   # nanobind check requires heavy dependencies such as tensorflow
   # which are less than ideal to be imported in children packages that
   # use it as build-system parameter.
