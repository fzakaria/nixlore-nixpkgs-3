From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/61] postgresql11: remove hard clang dependency for JIT support
Date: Tue, 10 Apr 2018 18:24:04 +0000
Message-ID: <38698.patch.8caf52331f6a@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/8caf52331f6a3d8c1ddaf2aa7fd0530c6c748e0f
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When JIT support was enabled, PGXS embedded a copy of clang-wrapper's
path into its $out, resulting in a large increase in closure size due
to dragging the whole compiler along. A similar problem existed
previously by way of binutils 'ld', which was worked around. Perform
that same workaround for clang-wrapper, too.

With JIT support enabled, this reduces the closure size of
postgresql11.out from ~1.4GB to ~410MB.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/servers/sql/postgresql/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index bd6f3c734421..dba3e6f8c83d 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -83,9 +83,6 @@ let
         moveToOutput "lib/*.a" "$out"
         moveToOutput "lib/libecpg*" "$out"
 
-        # Prevent a retained dependency on gcc-wrapper.
-        substituteInPlace "$out/lib/pgxs/src/Makefile.global" --replace ${stdenv.cc}/bin/ld ld
-
         if [ -z "''${dontDisableStatic:-}" ]; then
           # Remove static libraries in case dynamic are available.
           for i in $out/lib/*.a; do
@@ -95,6 +92,12 @@ let
             fi
           done
         fi
+
+        # Prevent a retained dependency on gcc-wrapper.
+        substituteInPlace "$out/lib/pgxs/src/Makefile.global" --replace ${stdenv.cc}/bin/ld ld
+      '' + lib.optionalString jitEnabled ''
+        # In the case of JIT support, prevent a retained dependency on clang-wrapper, too
+        substituteInPlace "$out/lib/pgxs/src/Makefile.global" --replace ${stdenv.cc}/bin/clang clang
       '';
 
     postFixup = lib.optionalString (!stdenv.isDarwin && stdenv.hostPlatform.libc == "glibc")
@@ -105,7 +108,7 @@ let
 
     doInstallCheck = false; # needs a running daemon?
 
-    disallowedReferences = lib.optionals (!jitEnabled) [ stdenv.cc ];
+    disallowedReferences = [ stdenv.cc ];
 
     passthru = {
       # Note: we export 'stdenv', because the chosen stdenv *might* be a llvmPackages-based
