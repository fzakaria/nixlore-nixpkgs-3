From: "Nathan Zadoks" <nathan@nathan7.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] env-friendly: init at 1.0.0
Date: Tue, 19 Jan 2016 12:42:29 +0000
Message-ID: <12474.patch.ee78a5f5547c@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474/commits/ee78a5f5547cf40a78571635bed4f06d41bb0c0e
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/env-friendly/Makefile    |  3 +++
 pkgs/misc/env-friendly/default.nix | 19 +++++++++++++++++++
 pkgs/misc/env-friendly/env.c       | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 4 files changed, 39 insertions(+)
 create mode 100644 pkgs/misc/env-friendly/Makefile
 create mode 100644 pkgs/misc/env-friendly/default.nix
 create mode 100644 pkgs/misc/env-friendly/env.c

diff --git a/pkgs/misc/env-friendly/Makefile b/pkgs/misc/env-friendly/Makefile
new file mode 100644
index 000000000000..b5f8bf201b84
--- /dev/null
+++ b/pkgs/misc/env-friendly/Makefile
@@ -0,0 +1,3 @@
+all: env
+install: env
+	install -D env $(out)/bin/env
diff --git a/pkgs/misc/env-friendly/default.nix b/pkgs/misc/env-friendly/default.nix
new file mode 100644
index 000000000000..b95546a76c1e
--- /dev/null
+++ b/pkgs/misc/env-friendly/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, musl, ... }:
+stdenv.mkDerivation {
+  name = "env-friendly-1.0.0";
+
+  unpackPhase = ''
+    cp -v ${./Makefile} Makefile
+    cp -v ${./env.c} env.c
+  '';
+
+  CFLAGS = "-isystem ${musl}/include -B${musl}/lib -L${musl}/lib";
+  LDFLAGS = "-static -Wl,--gc-sections";
+
+  meta = with stdenv.lib; {
+    description = "An environmentally friendly replacement for /usr/bin/env";
+    license = licenses.cc0;
+    maintainers = [ "Nathan Zadoks <nathan@nathan7.eu>" ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/misc/env-friendly/env.c b/pkgs/misc/env-friendly/env.c
new file mode 100644
index 000000000000..1768f9644be6
--- /dev/null
+++ b/pkgs/misc/env-friendly/env.c
@@ -0,0 +1,15 @@
+#include <unistd.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <errno.h>
+#include <string.h>
+int main(int argc, char *argv[]) {
+  if (argc < 2) {
+    fprintf(stderr, "%s: no command specified\n", argv[0]);
+    exit(-1);
+  }
+  execvp(argv[1], &argv[1]);
+  char* err = strerror(errno);
+  fprintf(stderr, "%s: %s: %s", argv[0], argv[1], err);
+  exit(127);
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0024b915acac..368bf0edd05c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -861,6 +861,8 @@ let
 
   ent = callPackage ../tools/misc/ent { };
 
+  env-friendly = callPackage ../misc/env-friendly {};
+
   facter = callPackage ../tools/system/facter {};
 
   fasd = callPackage ../tools/misc/fasd { };
