From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] julia: bound JULIA_IMAGE_THREADS during sysimage build
Date: Wed, 30 Dec 2026 20:43:47 +0000
Message-ID: <609567.patch.1ea87aa69948@nixpkgs.nixlore.dev>
In-Reply-To: <609567@nixpkgs.nixlore.dev>
References: <609567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609567/commits/1ea87aa69948dd3ecf3148b65a3a40b73bf0388d
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Julia's sysbase-o.a LLVM codegen defaults JULIA_IMAGE_THREADS to all
host CPUs, which makes sysimage partitioning host-dependent and causes
OOM kills on 16 GiB aarch64-linux builders (where 6 cloned CPU targets
are compiled simultaneously).

Set JULIA_IMAGE_THREADS=1 on aarch64 and 2 elsewhere in preBuild.

Assisted-by: Antigravity (Gemini Neon)
---
 pkgs/development/compilers/julia/generic.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 15453d2d394a..b543c4b68d9b 100644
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
