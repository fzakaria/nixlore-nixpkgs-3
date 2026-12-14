From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sandbox-runtime: build apply-seccomp on linux
Date: Mon, 14 Dec 2026 21:44:47 +0000
Message-ID: <602505.patch.21708f628fa5@nixpkgs.nixlore.dev>
In-Reply-To: <602505@nixpkgs.nixlore.dev>
References: <602505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602505/commits/21708f628fa5da29f9b598747205c70e5dceeca3
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sandbox-runtime/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/sa/sandbox-runtime/package.nix b/pkgs/by-name/sa/sandbox-runtime/package.nix
index a7cb075093ac..bf0ca0f24341 100644
--- a/pkgs/by-name/sa/sandbox-runtime/package.nix
+++ b/pkgs/by-name/sa/sandbox-runtime/package.nix
@@ -10,6 +10,7 @@
   # linux-only
   bubblewrap,
   socat,
+  pkgsStatic,
 
   versionCheckHook,
   nix-update-script,
@@ -31,6 +32,21 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-di2CbKfrlpiJWUgqSmklG3Uz+yxVFsSU2kBVb0U2cy0=";
 
+  nativeBuildInputs = lib.optional stdenv.hostPlatform.isLinux stdenv.cc;
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    pkgsStatic.libseccomp
+    stdenv.cc.libc.static
+  ];
+
+  postBuild = lib.optionalString stdenv.hostPlatform.isLinux ''
+    # node can't resolve .ts from .js
+    substituteInPlace vendor/seccomp/build.ts \
+      --replace-fail "../build-common.js" "../build-common.ts" \
+      --replace-fail gcc cc
+    node vendor/seccomp/build.ts
+  '';
+
   postFixup =
     let
       runtimeDeps = [
