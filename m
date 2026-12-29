From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.cvxopt: fix build on darwin
Date: Tue, 29 Dec 2026 23:12:25 +0000
Message-ID: <609197.patch.992a9ef83523@nixpkgs.nixlore.dev>
In-Reply-To: <609197@nixpkgs.nixlore.dev>
References: <609197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609197/commits/992a9ef83523664a7758657ff84ac246f51bbc0f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229231225.4pKCqyIcb6yc6pE3vJDH1BklLpBFbv6sFeE1tt870Fc@z>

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
