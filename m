From: "9bingyin" <realbingyin@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] bun: fix WebKit signing in Darwin sandbox
Date: Sat, 22 Aug 2026 12:53:51 +0000
Message-ID: <555390.patch.d5337467f1a5@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390/commits/d5337467f1a51345f9612ab4e827b81ca8c2e3ab
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822125351.VAyNPkj88bgBgRRZKTaEVYOs86e17_mMyfBHoPJFpKM@z>

Use Nix-provided codesign and codesign_allocate instead of the host
/usr/bin/codesign when signing jsc.

Assisted-by: pi (GPT-6.1 Sol)
---
 pkgs/by-name/bu/bun-unwrapped/webkit.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/bu/bun-unwrapped/webkit.nix b/pkgs/by-name/bu/bun-unwrapped/webkit.nix
index a14730e4d8c0..7a4f4c52999d 100644
--- a/pkgs/by-name/bu/bun-unwrapped/webkit.nix
+++ b/pkgs/by-name/bu/bun-unwrapped/webkit.nix
@@ -60,6 +60,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals isDarwin [
     cctools
     darwin.bootstrap_cmds
+    darwin.sigtool
   ];
 
   buildInputs = [
@@ -74,6 +75,12 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     libedit
   ];
 
+  postPatch = lib.optionalString isDarwin ''
+    substituteInPlace Source/cmake/WebKitMacros.cmake \
+      --replace-fail /usr/bin/codesign \
+        'CODESIGN_ALLOCATE=${cctools}/bin/${cctools.targetPrefix}codesign_allocate codesign'
+  '';
+
   # Review these settings against Bun's local WebKit build in webkit.ts.
   cmakeBuildType = "RelWithDebInfo";
   cmakeFlags = [
