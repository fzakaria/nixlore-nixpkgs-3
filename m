From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] gcc-wrapper: Add a helper to expand @file args.
Date: Mon, 18 Aug 2014 09:48:32 +0000
Message-ID: <3654.patch.40981699cfbb@nixpkgs.nixlore.dev>
In-Reply-To: <3654@nixpkgs.nixlore.dev>
References: <3654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3654/commits/40981699cfbb5cd13c521f8a15bbec3034987fcf
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't build it for GCC versions < 4.x, because if I haven't missed
something, GCC 3.x doesn't yet have support for this syntax. Also, we
don't build it when using native stdenv yet (too many things that could
go wrong, for example missing libiberty.a).

My initial approach for this was to write a sed script which should do
the expansion of the arguments. However, this turned out to result in
other outputs than GCC's native expansion mechanism and it didn't cover
all cases as well (for example nested @file arguments).

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/build-support/gcc-wrapper/builder.sh     |  7 ++++
 pkgs/build-support/gcc-wrapper/default.nix    |  5 +++
 .../gcc-wrapper/expand-response-files.c       | 40 +++++++++++++++++++
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/build-support/gcc-wrapper/expand-response-files.c

diff --git a/pkgs/build-support/gcc-wrapper/builder.sh b/pkgs/build-support/gcc-wrapper/builder.sh
index c79680712ee7..81087880fe93 100644
--- a/pkgs/build-support/gcc-wrapper/builder.sh
+++ b/pkgs/build-support/gcc-wrapper/builder.sh
@@ -72,6 +72,13 @@ else
     else
       ldPath="$binutils/bin"
     fi;
+
+    if test -n "$expandResponseFiles"; then
+        $gccPath/gcc -Wall $(< "$out/nix-support/libc-cflags") \
+            $expandResponseFiles \
+            -I $gcc/lib/*/*/*/plugin/include -liberty \
+            -o $out/nix-support/expand-response-files
+    fi
 fi
 
 
diff --git a/pkgs/build-support/gcc-wrapper/default.nix b/pkgs/build-support/gcc-wrapper/default.nix
index 8e8b0b909454..010fd9edd2d0 100644
--- a/pkgs/build-support/gcc-wrapper/default.nix
+++ b/pkgs/build-support/gcc-wrapper/default.nix
@@ -40,6 +40,11 @@ stdenv.mkDerivation {
   utils = ./utils.sh;
   addFlags = ./add-flags;
 
+  expandResponseFiles =
+    if builtins.compareVersions gccVersion "4.0.0" == 1
+    then ./expand-response-files.c
+    else null;
+
   inherit nativeTools nativeLibc nativePrefix gcc;
   libc = if nativeLibc then null else libc;
   binutils = if nativeTools then null else binutils;
diff --git a/pkgs/build-support/gcc-wrapper/expand-response-files.c b/pkgs/build-support/gcc-wrapper/expand-response-files.c
new file mode 100644
index 000000000000..e2e609c2f357
--- /dev/null
+++ b/pkgs/build-support/gcc-wrapper/expand-response-files.c
@@ -0,0 +1,40 @@
+/* This is a small helper to recursively expand GCC response files and return
+ * them as a BASH array called $params.
+ *
+ * See https://gcc.gnu.org/wiki/Response_Files for more information about it.
+ */
+
+#include <string.h>
+#include <stdlib.h>
+#include <stdio.h>
+
+#include <libiberty.h>
+
+int main(int argc, char **argv)
+{
+    int i, j;
+    const char *arg;
+    size_t arglen;
+
+    expandargv(&argc, &argv);
+
+    fputs("params=(", stdout);
+
+    for (i = 1; i < argc; ++i) {
+        arg = argv[i];
+        arglen = strlen(argv[i]);
+
+        fputs(" '", stdout);
+        for (j = 0; j < arglen; ++j) {
+            if (arg[j] == '\'')
+                fputs("'\\''", stdout);
+            else
+                putchar(arg[j]);
+        };
+        putchar('\'');
+    }
+
+    puts(" )\n");
+
+    return 0;
+}
