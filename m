From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dlib: honor cudaCapabilities in C++ and Python builds
Date: Fri, 25 Dec 2026 20:45:50 +0000
Message-ID: <607378.patch.3e6c0a913d48@nixpkgs.nixlore.dev>
In-Reply-To: <607378@nixpkgs.nixlore.dev>
References: <607378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607378/commits/3e6c0a913d48907fbb5a6f8635f1584080001a38
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/601856
Assisted-by: OpenAI Codex (GPT-6.3-astra)
---
 pkgs/by-name/dl/dlib/package.nix                 | 9 ++++-----
 pkgs/development/python-modules/dlib/default.nix | 1 +
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dl/dlib/package.nix b/pkgs/by-name/dl/dlib/package.nix
index bd8a63cb6f50..dfc12959548b 100644
--- a/pkgs/by-name/dl/dlib/package.nix
+++ b/pkgs/by-name/dl/dlib/package.nix
@@ -46,13 +46,12 @@
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (lib.cmakeBool "USE_NEON_INSTRUCTIONS" false)
-  ]
-  ++ lib.optionals cudaSupport [
-    (lib.cmakeFeature "DLIB_USE_CUDA_COMPUTE_CAPABILITIES" (
-      builtins.concatStringsSep "," (with cudaPackages.flags; map dropDots cudaCapabilities)
-    ))
   ];
 
+  env = lib.optionalAttrs cudaSupport {
+    CUDAARCHS = cudaPackages.flags.cmakeCudaArchitecturesString;
+  };
+
   nativeBuildInputs = [
     cmake
     pkg-config
diff --git a/pkgs/development/python-modules/dlib/default.nix b/pkgs/development/python-modules/dlib/default.nix
index c71bda7617fe..56a578089382 100644
--- a/pkgs/development/python-modules/dlib/default.nix
+++ b/pkgs/development/python-modules/dlib/default.nix
@@ -14,6 +14,7 @@ buildPythonPackage.override { inherit (dlib) stdenv; } {
     nativeBuildInputs
     buildInputs
     cmakeFlags
+    env
     passthru
     meta
     ;
