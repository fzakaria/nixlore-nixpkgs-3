From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cvxopt: fix darwin build with clang 23
Date: Mon, 28 Dec 2026 03:08:02 +0000
Message-ID: <608318.patch.68e5e0c3f0b4@nixpkgs.nixlore.dev>
In-Reply-To: <608318@nixpkgs.nixlore.dev>
References: <608318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608318/commits/68e5e0c3f0b49c077dba2bbcd757fc4dcb300c5f
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cvxopt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/cvxopt/default.nix b/pkgs/development/python-modules/cvxopt/default.nix
index 7e4176d11644..1cf2bcc31abd 100644
--- a/pkgs/development/python-modules/cvxopt/default.nix
+++ b/pkgs/development/python-modules/cvxopt/default.nix
@@ -83,6 +83,11 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     CVXOPT_BUILD_FFTW = "1";
     CVXOPT_FFTW_LIB_DIR = "${lib.getLib fftw}/lib";
     CVXOPT_FFTW_INC_DIR = "${lib.getDev fftw}/include";
+  }
+  // lib.optionalAttrs effectiveStdenv.hostPlatform.isDarwin {
+    # clang 23 makes -Wincompatible-pointer-types an error
+    # src/C/umfpack.c passes Py_ssize_t* (long*) where UMFPACK wants int64_t* (long long*)
+    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
   };
 
   nativeCheckInputs = [ unittestCheckHook ];
