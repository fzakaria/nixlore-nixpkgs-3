From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] julia: bound sysimage build memory usage
Date: Wed, 30 Dec 2026 20:43:47 +0000
Message-ID: <609567.patch.fe5d42392220@nixpkgs.nixlore.dev>
In-Reply-To: <609567@nixpkgs.nixlore.dev>
References: <609567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609567/commits/fe5d42392220087cac98a0fa96b9abfe07966701
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Export JULIA_IMAGE_THREADS (1 on aarch64, 2 elsewhere) in preBuild and pass JULIA_SYSIMG_BUILD_FLAGS=--heap-size-hint=1000M on aarch64 to keep peak memory bounded during sysimage generation (sysbase-o.a) on 16 GiB builders.

Assisted-by: Antigravity (Gemini Neon)
---
 pkgs/development/compilers/julia/generic.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 15453d2d394a..2980edbcd30d 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -125,10 +125,18 @@ stdenv.mkDerivation (finalAttrs: {
                      'cd $(dir $<) && $(TAR) -zxf $< && sed -i "s|/usr/bin/env perl|${lib.getExe buildPackages.perl}|" openssl-$(OPENSSL_VER)/Configure'
   '';
 
-  preBuild = lib.optionalString (lib.versionAtLeast version "1.11") ''
-    # terminfo dirs normally inaccessible in build sandbox
-    export TERMINFO="${ncurses.out}/share/terminfo/";
-  '';
+  preBuild =
+    lib.optionalString (lib.versionAtLeast version "1.11") ''
+      # terminfo dirs normally inaccessible in build sandbox
+      export TERMINFO="${ncurses.out}/share/terminfo/";
+    ''
+    + ''
+      # Bound parallel LLVM codegen threads during sysimage generation
+      # (sysbase-o.a) to keep peak RAM manageable and output partitioning
+      # deterministic across hosts. AArch64 compiles 6 cloned targets and
+      # OOMs 16 GiB builders with unbounded image threads.
+      export JULIA_IMAGE_THREADS=${if stdenv.hostPlatform.isAarch64 then "1" else "2"}
+    '';
 
   makeFlags = [
     "prefix=$(out)"
@@ -144,6 +152,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [
     "JULIA_CPU_TARGET=generic;cortex-a57;thunderx2t99;carmel,clone_all;apple-m1,base(3);neoverse-512tvb,base(3)"
+    # Keep GC heap bounded during multi-target sysimage generation so
+    # 16 GiB aarch64 builders do not OOM on sysbase-o.a
+    "JULIA_SYSIMG_BUILD_FLAGS=--heap-size-hint=1000M"
   ];
 
   postInstall = ''
