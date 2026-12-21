From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pynng: 0.8.1-unstable-2025-05-14 -> 0.9.0
Date: Mon, 21 Dec 2026 22:05:17 +0000
Message-ID: <605735.patch.245a3c19b27a@nixpkgs.nixlore.dev>
In-Reply-To: <605735@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735/commits/245a3c19b27af6ea8404d84447431024be98c8b1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221220517.ekIynHGAM2V9N3snvNMIVMDfFGULdm73hJNnKWD5szA@z>

Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
---
 .../python-modules/pynng/default.nix          | 31 ++++++++++++-------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
index 43d7d6b30601..63fde9199634 100644
--- a/pkgs/development/python-modules/pynng/default.nix
+++ b/pkgs/development/python-modules/pynng/default.nix
@@ -17,31 +17,33 @@ let
   nng = fetchFromGitHub {
     owner = "nanomsg";
     repo = "nng";
-    tag = "v1.6.0";
-    hash = "sha256-Kq8QxPU6SiTk0Ev2IJoktSPjVOlAS4/e1PQvw2+e8UA=";
+    tag = "v1.11";
+    hash = "sha256-yH/iK/DuVff2qby/wk6jJ9Tsmxrl9eMrb9bOxCzvmdA=";
   };
 
   mbedtls = fetchFromGitHub {
-    owner = "ARMmbed";
+    owner = "Mbed-TLS";
     repo = "mbedtls";
-    tag = "v3.5.1";
-    hash = "sha256-HxsHcGbSExp1aG5yMR/J3kPL4zqnmNoN5T5wfV3APaw=";
+    # Upstream pins v3.6.3.1, which doesn't build with GCC 16; this is the
+    # same LTS branch, at the patch release nixpkgs' own mbedtls is at.
+    tag = "v3.6.7";
+    hash = "sha256-t1ZPeFA3ftKaEIaXQ7RXZEsiOAYK4KSSm55SFr9g17A=";
   };
 
 in
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "pynng";
-  version = "0.8.1-unstable-2025-05-14";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "codypiersall";
     repo = "pynng";
-    rev = "2179328f8a858bbb3e177f66ac132bde4a5aa859";
-    hash = "sha256-TxIVcqc+4bro+krc1AWgLdZKGGuQ2D6kybHnv5z1oHg=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TX0MmMDuf2r+ZGFvXxC7PZKHC+ud/1f9/DWHFx/Rof0=";
   };
 
-  env.SETUPTOOLS_SCM_PRETEND_VERSION = "0.8.1";
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
 
   nativeBuildInputs = [
     cmake
@@ -53,6 +55,13 @@ buildPythonPackage {
     setuptools-scm
   ];
 
+  # Upstream pins setuptools only to keep the deprecated license field
+  # working on Python 3.8.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"setuptools==75.3.2",' '"setuptools",'
+  '';
+
   preBuild = ''
     cp -r ${mbedtls} mbedtls
     chmod -R +w mbedtls
@@ -89,4 +98,4 @@ buildPythonPackage {
     maintainers = with lib.maintainers; [ afermg ];
     platforms = lib.platforms.all;
   };
-}
+})
