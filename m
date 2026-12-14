From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sandbox-runtime: build apply-seccomp on linux
Date: Mon, 14 Dec 2026 21:44:47 +0000
Message-ID: <602505.patch.28adea592fb9@nixpkgs.nixlore.dev>
In-Reply-To: <602505@nixpkgs.nixlore.dev>
References: <602505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602505/commits/28adea592fb93a4309fba516c0e25bf1185203b5
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sandbox-runtime/package.nix | 23 +++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/by-name/sa/sandbox-runtime/package.nix b/pkgs/by-name/sa/sandbox-runtime/package.nix
index a7cb075093ac..da9a14616be1 100644
--- a/pkgs/by-name/sa/sandbox-runtime/package.nix
+++ b/pkgs/by-name/sa/sandbox-runtime/package.nix
@@ -10,6 +10,7 @@
   # linux-only
   bubblewrap,
   socat,
+  pkgsStatic,
 
   versionCheckHook,
   nix-update-script,
@@ -31,6 +32,28 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-di2CbKfrlpiJWUgqSmklG3Uz+yxVFsSU2kBVb0U2cy0=";
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    pkgsStatic.libseccomp
+    stdenv.cc.libc.static
+  ];
+
+  # node can't resolve .ts from .js
+  postBuild = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace vendor/seccomp/build.ts \
+      --replace-fail \
+        "../build-common.js" \
+        "../build-common.ts" \
+      --replace-fail \
+        gcc \
+        cc
+
+    node vendor/seccomp/build.ts
+  '';
+
   postFixup =
     let
       runtimeDeps = [
