From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dsp56300: move to top-level
Date: Tue, 29 Dec 2026 20:43:57 +0000
Message-ID: <609104.patch.bccba3b7b33a@nixpkgs.nixlore.dev>
In-Reply-To: <609104@nixpkgs.nixlore.dev>
References: <609104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609104/commits/bccba3b7b33a90cb64c0e33bb6c3fdeb9b7f948c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/ds/dsp56300/package.nix | 71 ++++++++++++++++++++++++++++
 pkgs/by-name/xe/xemu/dsp56300.nix    | 70 ---------------------------
 pkgs/by-name/xe/xemu/package.nix     |  7 +--
 3 files changed, 72 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/ds/dsp56300/package.nix
 delete mode 100644 pkgs/by-name/xe/xemu/dsp56300.nix

diff --git a/pkgs/by-name/ds/dsp56300/package.nix b/pkgs/by-name/ds/dsp56300/package.nix
new file mode 100644
index 000000000000..d6e6e022c7a6
--- /dev/null
+++ b/pkgs/by-name/ds/dsp56300/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  testers,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dsp56300";
+  # nixpkgs-update: no auto update
+  # xemu and libretro.xemu pin a specific version of this library (subprojects/dsp56300),
+  # so update it together with them.
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "xemu-project";
+    repo = "dsp56300";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a2j9kle2VMdSxDtTcfD3MmYtk0ZHgifJcrVNu7XNtMw=";
+  };
+
+  cargoHash = "sha256-d69CVAWP8oApgqYFnAFp9lehU4Eo0TrsSyaXOVii7UE=";
+
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  # Upstream ships no pkg-config file; xemu looks the library up as dsp56300-emu-ffi
+  postInstall = ''
+    install -Dm644 crates/emu-ffi/include/dsp56300.h -t $dev/include
+    install -Dm644 $out/lib/libdsp56300_emu_ffi.a -t $dev/lib
+    rm -r $out/lib
+
+    mkdir -p $dev/lib/pkgconfig
+    cat > $dev/lib/pkgconfig/dsp56300-emu-ffi.pc <<EOF
+    prefix=$dev
+    libdir=\''${prefix}/lib
+    includedir=\''${prefix}/include
+
+    Name: dsp56300-emu-ffi
+    Description: C FFI bindings for the DSP56300 emulator
+    Version: ${finalAttrs.version}
+    Libs: -L\''${libdir} -ldsp56300_emu_ffi
+    Libs.private: ${
+      if stdenv.hostPlatform.isDarwin then "-lpthread -lm -framework Security" else "-lpthread -ldl -lm"
+    }
+    Cflags: -I\''${includedir}
+    EOF
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = {
+    description = "Motorola DSP56300 assembler, disassembler and JIT emulator";
+    homepage = "https://github.com/xemu-project/dsp56300";
+    changelog = "https://github.com/xemu-project/dsp56300/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ iedame ];
+    mainProgram = "dsp56300-emu";
+    pkgConfigModules = [ "dsp56300-emu-ffi" ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/xe/xemu/dsp56300.nix b/pkgs/by-name/xe/xemu/dsp56300.nix
deleted file mode 100644
index 92134e1030e0..000000000000
--- a/pkgs/by-name/xe/xemu/dsp56300.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  testers,
-  versionCheckHook,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "dsp56300";
-  # No updateScript: xemu pins a specific version of this library (subprojects/dsp56300),
-  # so update it together with xemu.
-  version = "0.1.3";
-
-  src = fetchFromGitHub {
-    owner = "xemu-project";
-    repo = "dsp56300";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-a2j9kle2VMdSxDtTcfD3MmYtk0ZHgifJcrVNu7XNtMw=";
-  };
-
-  cargoHash = "sha256-d69CVAWP8oApgqYFnAFp9lehU4Eo0TrsSyaXOVii7UE=";
-
-  __structuredAttrs = true;
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  # Upstream ships no pkg-config file; xemu looks the library up as dsp56300-emu-ffi
-  postInstall = ''
-    install -Dm644 crates/emu-ffi/include/dsp56300.h -t $dev/include
-    install -Dm644 $out/lib/libdsp56300_emu_ffi.a -t $dev/lib
-    rm -r $out/lib
-
-    mkdir -p $dev/lib/pkgconfig
-    cat > $dev/lib/pkgconfig/dsp56300-emu-ffi.pc <<EOF
-    prefix=$dev
-    libdir=\''${prefix}/lib
-    includedir=\''${prefix}/include
-
-    Name: dsp56300-emu-ffi
-    Description: C FFI bindings for the DSP56300 emulator
-    Version: ${finalAttrs.version}
-    Libs: -L\''${libdir} -ldsp56300_emu_ffi
-    Libs.private: ${
-      if stdenv.hostPlatform.isDarwin then "-lpthread -lm -framework Security" else "-lpthread -ldl -lm"
-    }
-    Cflags: -I\''${includedir}
-    EOF
-  '';
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-  meta = {
-    description = "Motorola DSP56300 assembler, disassembler and JIT emulator";
-    homepage = "https://github.com/xemu-project/dsp56300";
-    changelog = "https://github.com/xemu-project/dsp56300/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ iedame ];
-    mainProgram = "dsp56300-emu";
-    pkgConfigModules = [ "dsp56300-emu-ffi" ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
index 8307cdbfc8a6..928784cd6792 100644
--- a/pkgs/by-name/xe/xemu/package.nix
+++ b/pkgs/by-name/xe/xemu/package.nix
@@ -30,14 +30,11 @@
   cacert,
   darwin,
   desktopToDarwinBundle,
-  callPackage,
+  dsp56300,
   xxhash,
   tomlplusplus,
 }:
 
-let
-  dsp56300 = callPackage ./dsp56300.nix { };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xemu";
   version = "0.8.141";
@@ -170,8 +167,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru = { inherit dsp56300; };
-
   meta = {
     homepage = "https://xemu.app/";
     description = "Original Xbox emulator";
