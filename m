From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/61] postgresql11: keep bitcode/llvmjit.so in $out, not $lib
Date: Tue, 10 Apr 2018 18:24:05 +0000
Message-ID: <38698.patch.91841ffa74f6@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/91841ffa74f616f65af5ea5fb421fa534c26acaa
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With JIT support enabled, the Postgres build system keeps a copy of
bitcode for the server, and a new llvmjit.so extension, in the $lib
output. However, this bloats the closure of any libpq-dependent
libraries by requiring a hard dependency on libLLVM.so, as well as the
actual bitcode files (which aren't useful at all to clients).

Moving both of these into $out does not hurt binary output size (since
it already was dependent on $lib anyway), but does help all clients.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/servers/sql/postgresql/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
index dba3e6f8c83d..2e08d5fa3f18 100644
--- a/pkgs/servers/sql/postgresql/default.nix
+++ b/pkgs/servers/sql/postgresql/default.nix
@@ -98,6 +98,11 @@ let
       '' + lib.optionalString jitEnabled ''
         # In the case of JIT support, prevent a retained dependency on clang-wrapper, too
         substituteInPlace "$out/lib/pgxs/src/Makefile.global" --replace ${stdenv.cc}/bin/clang clang
+
+        # Move the bitcode and libllvmjit.so library out of $lib; otherwise, every client that
+        # depends on libpq.so will also have libLLVM.so in its closure too, bloating it
+        moveToOutput "lib/bitcode" "$out"
+        moveToOutput "lib/llvmjit*" "$out"
       '';
 
     postFixup = lib.optionalString (!stdenv.isDarwin && stdenv.hostPlatform.libc == "glibc")
