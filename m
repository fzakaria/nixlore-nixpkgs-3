From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openbsd.mklocale: add package
Date: Sun, 20 Dec 2026 17:42:30 +0000
Message-ID: <605140.patch.510dc43d653e@nixpkgs.nixlore.dev>
In-Reply-To: <605140@nixpkgs.nixlore.dev>
References: <605140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605140/commits/510dc43d653ebf9f71c15fa5bd03f0e61f5757c0
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../os-specific/bsd/openbsd/pkgs/mklocale.nix | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/mklocale.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/mklocale.nix b/pkgs/os-specific/bsd/openbsd/pkgs/mklocale.nix
new file mode 100644
index 000000000000..abd19a3b262e
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/mklocale.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  mkDerivation,
+  byacc,
+  flex,
+  compat,
+}:
+
+mkDerivation {
+  path = "usr.bin/mklocale";
+  extraPaths = [
+    "lib/libc/locale/runetype.h"
+    "lib/libc/include/ctype_private.h"
+  ];
+
+  extraNativeBuildInputs = [
+    byacc
+    flex
+  ];
+
+  buildInputs = lib.optional stdenv.hostPlatform.isLinux compat;
+
+  # OpenBSD's private libc headers expect __packed and visibility macros.
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux (toString [
+    "-include sys/cdefs.h"
+    "-D__BEGIN_HIDDEN_DECLS="
+    "-D__END_HIDDEN_DECLS="
+  ]);
+
+  meta = {
+    description = "Generator for OpenBSD LC_CTYPE locale files";
+    license = lib.licenses.bsd3;
+    mainProgram = "mklocale";
+    platforms = lib.platforms.openbsd ++ lib.platforms.linux;
+  };
+}
