From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bcc.libbpf-tools: init at 0.37.0
Date: Sun, 08 Feb 2026 06:38:55 +0000
Message-ID: <488231.patch.22ecb9260250@nixpkgs.nixlore.dev>
In-Reply-To: <488231@nixpkgs.nixlore.dev>
References: <488231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488231/commits/22ecb9260250e0518173dd3ad095be73d2990c61
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (GLM 5.3 Flash)
---
 .../bc/bcc/libbpf-tools-makefile.patch        | 39 ++++++++++
 pkgs/by-name/bc/bcc/package.nix               | 75 +++++++++++++++++--
 2 files changed, 108 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/bc/bcc/libbpf-tools-makefile.patch

diff --git a/pkgs/by-name/bc/bcc/libbpf-tools-makefile.patch b/pkgs/by-name/bc/bcc/libbpf-tools-makefile.patch
new file mode 100644
index 000000000000..e3c2997fc21a
--- /dev/null
+++ b/pkgs/by-name/bc/bcc/libbpf-tools-makefile.patch
@@ -0,0 +1,39 @@
+--- a/Makefile
++++ b/Makefile
+@@ -122,7 +122,6 @@
+ ifeq ($(USE_BLAZESYM),1)
+ COMMON_OBJ += \
+ 	$(LIBBLAZESYM_OBJ) \
+-	$(OUTPUT)/blazesym.h \
+ 	#
+ endif
+
+@@ -166,17 +165,6 @@
+ 	$(call msg,CLEAN)
+ 	$(Q)rm -rf $(OUTPUT) $(APPS) $(APP_ALIASES)
+
+-$(LIBBLAZESYM_SRC)/target/release/libblazesym_c.a::
+-	$(Q)cd $(LIBBLAZESYM_SRC) && $(CARGO) build --release --package=blazesym-c
+-
+-$(LIBBLAZESYM_OBJ): $(LIBBLAZESYM_SRC)/target/release/libblazesym_c.a | $(OUTPUT)
+-	$(call msg,LIB,$@)
+-	$(Q)cp $(LIBBLAZESYM_SRC)/target/release/libblazesym_c.a $@
+-
+-$(OUTPUT)/blazesym.h: $(LIBBLAZESYM_SRC)/target/release/libblazesym_c.a | $(OUTPUT)
+-	$(call msg,INC,$@)
+-	$(Q)cp $(LIBBLAZESYM_INC)/blazesym.h $@
+-
+ $(OUTPUT) $(OUTPUT)/libbpf $(BPFTOOL_OUTPUT):
+ 	$(call msg,MKDIR,$@)
+ 	$(Q)mkdir -p $@
+@@ -189,10 +177,6 @@
+ 	$(call msg,BINARY,$@)
+ 	$(Q)$(CC) $(CFLAGS) $^ $(LDFLAGS) -lelf -lz -o $@
+
+-ifeq ($(USE_BLAZESYM),1)
+-$(patsubst %,$(OUTPUT)/%.o,$(BZ_APPS)): $(OUTPUT)/blazesym.h
+-endif
+-
+ $(patsubst %,$(OUTPUT)/%.o,$(APPS)): %.o: %.skel.h
+
+ $(OUTPUT)/%.o: %.c $(wildcard %.h) $(LIBBPF_OBJ) | $(OUTPUT)
diff --git a/pkgs/by-name/bc/bcc/package.nix b/pkgs/by-name/bc/bcc/package.nix
index 2dd6dd38e71f..625e874f9af6 100644
--- a/pkgs/by-name/bc/bcc/package.nix
+++ b/pkgs/by-name/bc/bcc/package.nix
@@ -1,6 +1,8 @@
 {
   audit,
   bash,
+  blazesym-c,
+  bpftools,
   bison,
   cmake,
   elfutils,
@@ -9,24 +11,26 @@
   iperf,
   lib,
   libbpf,
+  libbfd,
+  libcap,
+  linuxHeaders,
   llvmPackages_21,
   luajit,
   makeWrapper,
   netperf,
   nixosTests,
+  openssl,
   python3Packages,
   readline,
   removeReferencesTo,
   replaceVars,
+  stdenv,
+  testers,
   zip,
 }:
 let
   llvmPackages = llvmPackages_21; # currently it won't build with newer LLVM
-in
-python3Packages.buildPythonApplication rec {
-  pname = "bcc";
   version = "0.37.0";
-  pyproject = false;
 
   src = fetchFromGitHub {
     owner = "iovisor";
@@ -35,6 +39,52 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-OfQWqZ7yyN+rs6PJP5QUIn07QdxOiBoUEetGQPp6KJo=";
   };
 
+  libbpf-tools = stdenv.mkDerivation (finalAttrs: {
+    pname = "libbpf-tools";
+    inherit version src;
+
+    sourceRoot = "${finalAttrs.src.name}/libbpf-tools";
+
+    patches = [
+      # Use system blazesym instead of building from source
+      ./libbpf-tools-makefile.patch
+    ];
+
+    nativeBuildInputs = [
+      bpftools
+      llvmPackages.clang
+      llvmPackages.llvm
+    ];
+
+    buildInputs = [
+      blazesym-c
+      llvmPackages.libclang
+      elfutils
+      libbpf
+      linuxHeaders
+      openssl
+      libbfd
+      libcap
+    ];
+
+    hardeningDisable = [ "all" ];
+
+    makeFlags = [
+      "prefix=${placeholder "out"}"
+      "USE_BLAZESYM=1"
+      "BPFTOOL=${lib.getExe' bpftools "bpftool"}"
+      "LIBBPF_OBJ=${libbpf}/lib/libbpf.a"
+      "LIBBLAZESYM_OBJ=${blazesym-c}/lib/libblazesym_c.a"
+    ];
+  });
+in
+python3Packages.buildPythonApplication rec {
+  pname = "bcc";
+  inherit version;
+  pyproject = false;
+
+  inherit src;
+
   patches = [
     # This is needed until we fix
     # https://github.com/NixOS/nixpkgs/issues/40427
@@ -132,8 +182,21 @@ python3Packages.buildPythonApplication rec {
     "man"
   ];
 
-  passthru.tests = {
-    bpf = nixosTests.bpf;
+  passthru = {
+    tests = {
+      bpf = nixosTests.bpf;
+      libbpf-tools = testers.runCommand {
+        name = "bcc-libbpf-tools";
+        nativeBuildInputs = [ libbpf-tools ];
+        script = ''
+          ${lib.getExe' libbpf-tools "syscount"} -h >/dev/null
+
+          touch $out
+        '';
+      };
+    };
+
+    libbpf-tools = libbpf-tools;
   };
 
   meta = {
