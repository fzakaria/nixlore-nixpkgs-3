From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sandbox-runtime: fix musl evaluation and simplify static linking
Date: Sat, 19 Dec 2026 02:37:18 +0000
Message-ID: <604489.patch.025623221b5f@nixpkgs.nixlore.dev>
In-Reply-To: <604489@nixpkgs.nixlore.dev>
References: <604489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604489/commits/025623221b5f35d1500340f28bbcc85e0c795d2c
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/sa/sandbox-runtime/package.nix | 26 ++++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sa/sandbox-runtime/package.nix b/pkgs/by-name/sa/sandbox-runtime/package.nix
index da9a14616be1..4e26ac96aa68 100644
--- a/pkgs/by-name/sa/sandbox-runtime/package.nix
+++ b/pkgs/by-name/sa/sandbox-runtime/package.nix
@@ -4,13 +4,15 @@
   buildNpmPackage,
   fetchFromGitHub,
 
+  # buildInputs
+  libseccomp,
+
   # runtime dependencies
   ripgrep,
   which,
   # linux-only
   bubblewrap,
   socat,
-  pkgsStatic,
 
   versionCheckHook,
   nix-update-script,
@@ -37,19 +39,31 @@ buildNpmPackage (finalAttrs: {
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    pkgsStatic.libseccomp
-    stdenv.cc.libc.static
+    libseccomp
+    # Keep libc.so ahead of libc.a for the filter generator.
+    stdenv.cc.libc
+    (stdenv.cc.libc.static or null)
   ];
 
-  # node can't resolve .ts from .js
+  # - node can't resolve .ts from .js
+  # - Only the installed helper needs to be static.
   postBuild = lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace vendor/seccomp/build.ts \
       --replace-fail \
         "../build-common.js" \
         "../build-common.ts" \
       --replace-fail \
-        gcc \
-        cc
+        "'gcc'" \
+        "'$CC'" \
+      --replace-fail \
+        "'strip'" \
+        "'$STRIP'" \
+      --replace-fail \
+        "'-static', " \
+        "" \
+      --replace-fail \
+        "join(OUT, 'apply-seccomp')," \
+        "join(OUT, 'apply-seccomp'), '-static',"
 
     node vendor/seccomp/build.ts
   '';
