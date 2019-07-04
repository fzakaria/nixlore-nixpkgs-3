From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] Inline flags file and tidy
Date: Thu, 04 Jul 2019 22:53:34 +0000
Message-ID: <64319.patch.01af201b9ed2@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319/commits/01af201b9ed20004ca88795041acbee639a39271
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/cling/default.nix            | 41 ++++++++++++++-----
 pkgs/development/interpreters/cling/flags.nix | 27 ------------
 2 files changed, 30 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/development/interpreters/cling/flags.nix

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index 5331d4bfbb78..d8b10003675f 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -9,15 +9,8 @@
   makeWrapper,
   runCommand,
   llvmPackages_5,
-  callPackage,
-
-  # Provide flags to Cling to prevent it from looking for system include paths,
-  # and pass it the paths to glibc and the LLVM C++
-  isolate ? true,
-
-  # Produce a "standalone" version of Cling, suitable for running as an executable.
-  # If set to false, the output will include extra files for using Cling as a library.
-  standalone ? false
+  gcc-unwrapped,
+  glibc
 }:
 
 let
@@ -70,13 +63,39 @@ let
     ];
   };
 
+  # The flags passed to the wrapped cling should
+  # a) prevent it from searching for system include files and libs, and
+  # b) provide it with the include files and libs it needs (C and C++ standard library)
+
+  # These are also exposed as cling.flags because it's handy to be able to pass them
+  # to tools that wrap Cling, particularly Jupyter kernels such as xeus-cling and the built-in
+  # jupyter-cling-kernel. Both of these use Cling as a library by linking against
+  # libclingJupyter.so, so the makeWrapper approach to wrapping the binary doesn't work.
+  # Thus, if you're packaging a Jupyter kernel, you either need to pass these flags as extra
+  # args to xcpp (for xeus-cling) or put them in the environment variable CLING_OPTS
+  # (for jupyter-cling-kernel)
+  flags = [
+    "-nostdinc"
+    "-nostdinc++"
+    "-I" "${gcc-unwrapped}/include/c++/9.3.0"
+    "-I" "${clingUnwrapped}/include"
+    "-I" "${glibc.dev}/include"
+    "-I" "${gcc-unwrapped}/include/c++/9.3.0/x86_64-unknown-linux-gnu"
+    "-I" "${clingUnwrapped}/lib/clang/5.0.2/include"
+    "-L" "${clingUnwrapped}/lib"
+  ];
+
   cling = runCommand "cling-isolated" {
     buildInputs = [makeWrapper];
     inherit clingUnwrapped;
+    inherit flags;
   } ''
     makeWrapper $clingUnwrapped/bin/cling $out/bin/cling \
-      --add-flags "${envToUse.lib.concatStringsSep " " (callPackage ./flags.nix {cling = clingUnwrapped;})}"
+      --add-flags "$flags"
   '';
 in
 
-cling // { unwrapped = clingUnwrapped; }
+cling // {
+  unwrapped = clingUnwrapped;
+  flags = flags;
+}
diff --git a/pkgs/development/interpreters/cling/flags.nix b/pkgs/development/interpreters/cling/flags.nix
deleted file mode 100644
index f93c48b8165a..000000000000
--- a/pkgs/development/interpreters/cling/flags.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{cling, gcc-unwrapped, glibc}:
-
-# This file contains a list of flags used to "isolate" a Cling installation.
-# This means
-# a) prevent it from searching for system include files and libs
-# b) provide it with the include files and libs it needs (C and C++ standard library)
-
-# This is provided as a separate file because it's handy to be able to be able to pass them
-# to tools that wrap Cling, particularly Jupyter kernels such as xeus-cling and the built-in
-# jupyter-cling-kernel.
-
-# Both of these use Cling as a library by linking against libclingJupyter.so, so the
-# makeWrapper approach to wrapping the binary doesn't work.
-# Thus, if you're packaging a Jupyter kernel, you either need to pass these flags as extra
-# args to xcpp (for xeus-cling) or put them in the environment variable CLING_OPTS
-# (for jupyter-cling-kernel)
-
-[
-  "-nostdinc"
-  "-nostdinc++"
-  "-I" "${gcc-unwrapped}/include/c++/9.3.0"
-  "-I" "${cling}/include"
-  "-I" "${glibc.dev}/include"
-  "-I" "${gcc-unwrapped}/include/c++/9.3.0/x86_64-unknown-linux-gnu"
-  "-I" "${cling}/lib/clang/5.0.2/include"
-  "-L" "${cling}/lib"
-]
