From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aflplusplus: init at 2.64c
Date: Tue, 21 Apr 2020 21:06:39 +0000
Message-ID: <85720.patch.05fb67e4563d@nixpkgs.nixlore.dev>
In-Reply-To: <85720@nixpkgs.nixlore.dev>
References: <85720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85720/commits/05fb67e4563da20d377ebd62d6e74ff1beb8c1eb
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds the aflplusplus package.
The aflplusplus package is a fork of the afl package, which is already
included in the nixpkgs repository. Currently, only source fuzzing mode
is supported, as I'm not too interested in supporting the qemu fuzzing
mode.

If anyone wants to take a stab at it, make sure to make a separate
derivation for the qemu build and, ideally, make it so that the qemu
mode/build can be disabled. This prevents issues where aflplusplus
can't be used anymore even if you don't use the qemu mode.
---
 pkgs/tools/security/aflplusplus/default.nix | 52 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  5 ++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/tools/security/aflplusplus/default.nix

diff --git a/pkgs/tools/security/aflplusplus/default.nix b/pkgs/tools/security/aflplusplus/default.nix
new file mode 100644
index 000000000000..6199eaa073da
--- /dev/null
+++ b/pkgs/tools/security/aflplusplus/default.nix
@@ -0,0 +1,52 @@
+{ stdenv, stdenvNoCC, fetchFromGitHub, makeWrapper, fetchgit
+, clang_9, llvm_9, gcc9, which, gmp, python3
+}:
+
+let
+  aflplusplus = stdenvNoCC.mkDerivation rec {
+    pname = "aflplusplus";
+    version = "2.64c";
+
+    src = fetchFromGitHub {
+      owner = "vanhauser-thc";
+      repo = pname;
+      rev = "${version}";
+      sha256 = "0n618pk6nlmkcbv1qm05fny4mnhcprrw0ppmra1phvk1y22iildj";
+    };
+
+    enableParallelBuilding = true;
+
+    nativeBuildInputs = [ makeWrapper which clang_9 gcc9 ];
+    # python3 is not fully required, but used for the plugin/custom mutator system.
+    buildInputs = [ llvm_9 gmp python3 ];
+
+    makeFlags = [ "PREFIX=$(out)" ];
+    # Only build the source-code fuzzers here for now.
+    buildPhase = ''
+      make source-only $makeFlags -j$NIX_BUILD_CORES
+    '';
+
+    checkPhase = ''
+      make tests
+    '';
+
+    postInstall = ''
+      # Patch shebangs before wrapping
+      patchShebangs $out/bin
+    '';
+
+    meta = {
+      description = "Powerful fuzzer via genetic algorithms and instrumentation";
+      longDescription = ''
+        AFL++ is a fork of AFL with community patches and improved performance.
+        AFL(++) is a fuzzer that can help find bugs in source code written in C or C++.
+        It implements guided fuzzing that helps finding testcases for bugs quickly.
+      '';
+      homepage    = "https://github.com/vanhauser-thc/AFLplusplus";
+      license     = stdenv.lib.licenses.asl20;
+      platforms   = ["x86_64-linux" "i686-linux"];
+      maintainers = with stdenv.lib.maintainers; [ Mindavi ];
+    };
+  };
+in aflplusplus
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7e45856b05d7..0bf243f1f961 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -573,6 +573,11 @@ in
     stdenv = clangStdenv;
   };
 
+  aflplusplus = callPackage ../tools/security/aflplusplus {
+    stdenv = clangStdenv;
+  };
+
+
   libdislocator = callPackage ../tools/security/afl/libdislocator.nix { };
 
   afpfs-ng = callPackage ../tools/filesystems/afpfs-ng { };
