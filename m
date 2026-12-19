From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sandbox-runtime: fix musl evaluation and simplify static linking
Date: Sat, 19 Dec 2026 02:37:18 +0000
Message-ID: <604489.patch.225724971276@nixpkgs.nixlore.dev>
In-Reply-To: <604489@nixpkgs.nixlore.dev>
References: <604489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604489/commits/225724971276417846f9310885b2b85561961480
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/sa/sandbox-runtime/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sa/sandbox-runtime/package.nix b/pkgs/by-name/sa/sandbox-runtime/package.nix
index da9a14616be1..880cf2e1630d 100644
--- a/pkgs/by-name/sa/sandbox-runtime/package.nix
+++ b/pkgs/by-name/sa/sandbox-runtime/package.nix
@@ -10,7 +10,7 @@
   # linux-only
   bubblewrap,
   socat,
-  pkgsStatic,
+  libseccomp,
 
   versionCheckHook,
   nix-update-script,
@@ -37,19 +37,21 @@ buildNpmPackage (finalAttrs: {
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    pkgsStatic.libseccomp
-    stdenv.cc.libc.static
+    libseccomp
+    # Keep libc.so ahead of libc.a for the filter generator.
+    stdenv.cc.libc
+    (stdenv.cc.libc.static or null)
   ];
 
   # node can't resolve .ts from .js
   postBuild = lib.optionalString stdenv.hostPlatform.isLinux ''
+    # Only the installed helper needs to be static.
     substituteInPlace vendor/seccomp/build.ts \
-      --replace-fail \
-        "../build-common.js" \
-        "../build-common.ts" \
-      --replace-fail \
-        gcc \
-        cc
+      --replace-fail "../build-common.js" "../build-common.ts" \
+      --replace-fail "'gcc'" "'$CC'" \
+      --replace-fail "'strip'" "'$STRIP'" \
+      --replace-fail "'-static', " "" \
+      --replace-fail "join(OUT, 'apply-seccomp')," "join(OUT, 'apply-seccomp'), '-static',"
 
     node vendor/seccomp/build.ts
   '';
