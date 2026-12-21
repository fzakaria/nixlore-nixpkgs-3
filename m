From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: add lib64 to the rpath of multilib target libraries
Date: Mon, 21 Dec 2026 21:51:31 +0000
Message-ID: <605731.patch.c183adc18c02@nixpkgs.nixlore.dev>
In-Reply-To: <605731@nixpkgs.nixlore.dev>
References: <605731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605731/commits/c183adc18c02fa8b3e1edaddf8223fcaf13ac82a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With multilib, lib/ holds the 32-bit target libraries and the 64-bit ones
are installed to lib64/, but only lib/ was added to their rpath. The
64-bit libasan.so therefore could not find libstdc++.so at runtime,
failing tests.cc-wrapper.gccTests.gccMultiStdenv.

Only gcc_multi changes; the non-multilib gcc derivations stay the same.

Assisted-by: claude-opus-5-5
---
 pkgs/development/compilers/gcc/common/builder.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 523ffacecb52..051f5669005e 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -69,7 +69,11 @@ originalAttrs:
       if test "$staticCompiler" = "1"; then
           EXTRA_LDFLAGS="-static"
       elif test "''${NIX_DONT_SET_RPATH-}" != "1"; then
-          EXTRA_LDFLAGS="-Wl,-rpath,''${!outputLib}/lib"
+          EXTRA_LDFLAGS="-Wl,-rpath,''${!outputLib}/lib${
+            # With multilib, lib/ holds the 32-bit libraries and the 64-bit ones
+            # are in lib64/, e.g. libasan.so needs libstdc++.so from there.
+            lib.optionalString enableMultilib " -Wl,-rpath,\${!outputLib}/lib64"
+          }"
       else
           EXTRA_LDFLAGS=""
       fi
