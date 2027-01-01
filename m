From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] box86: Migrate to by-name
Date: Fri, 01 Jan 2027 18:53:53 +0000
Message-ID: <610247.patch.f2c675654b0c@nixpkgs.nixlore.dev>
In-Reply-To: <610247@nixpkgs.nixlore.dev>
References: <610247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610247/commits/f2c675654b0ca20e35f5d8de925635f386e185d7
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101185353.XLeX7fifwynlv6L1oEOWP2PvnKGRbRJkFOsq984svX0@z>

Co-authored-by: guylamar2006 <4555064+guylamar2006@users.noreply.github.com>
---
 pkgs/applications/emulators/box86/default.nix | 102 ----------------
 pkgs/by-name/bo/box86/package.nix             | 114 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  17 ---
 3 files changed, 114 insertions(+), 119 deletions(-)
 delete mode 100644 pkgs/applications/emulators/box86/default.nix
 create mode 100644 pkgs/by-name/bo/box86/package.nix

diff --git a/pkgs/applications/emulators/box86/default.nix b/pkgs/applications/emulators/box86/default.nix
deleted file mode 100644
index 30d4fb07e042..000000000000
--- a/pkgs/applications/emulators/box86/default.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  buildPackages,
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  python3,
-  withDynarec ? stdenv.hostPlatform.isAarch32,
-  runCommand,
-  hello-x86_32,
-}:
-
-# Currently only supported on specific archs
-assert withDynarec -> stdenv.hostPlatform.isAarch32;
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "box86";
-  version = "0.3.8";
-
-  src = fetchFromGitHub {
-    owner = "ptitSeb";
-    repo = "box86";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-/xeyb4NK5ZzPevlAjjSnc6JAmsmqnx3slaMfPLL9dYI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    python3
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "NOGIT" true)
-
-    # Arch mega-option
-    (lib.cmakeBool "POWERPCLE" (stdenv.hostPlatform.isPower && stdenv.hostPlatform.isLittleEndian))
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isi686 [
-    # x86 has no arch-specific mega-option, manually enable the options that apply to it
-    (lib.cmakeBool "LD80BITS" true)
-    (lib.cmakeBool "NOALIGN" true)
-  ]
-  ++ [
-    # Arch dynarec
-    (lib.cmakeBool "ARM_DYNAREC" (withDynarec && stdenv.hostPlatform.isAarch))
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm 0755 box86 "$out/bin/box86"
-
-    runHook postInstall
-  '';
-
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-
-  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    echo Checking if it works
-    $out/bin/box86 -v
-
-    echo Checking if Dynarec option was respected
-    $out/bin/box86 -v | grep ${lib.optionalString (!withDynarec) "-v"} Dynarec
-
-    runHook postInstallCheck
-  '';
-
-  passthru = {
-    # gitUpdater for local system, otherwise we're cross-compiling gitUpdater
-    updateScript = buildPackages.gitUpdater { rev-prefix = "v"; };
-    tests.hello =
-      runCommand "box86-test-hello" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
-        # There is no actual "Hello, world!" with any of the logging enabled, and with all logging disabled it's hard to
-        # tell what problems the emulator has run into.
-        ''
-          BOX86_NOBANNER=0 BOX86_LOG=1 box86 ${lib.getExe hello-x86_32} --version | tee $out
-        '';
-  };
-
-  meta = {
-    homepage = "https://box86.org/";
-    description = "Lets you run x86 Linux programs on non-x86 Linux systems";
-    changelog = "https://github.com/ptitSeb/box86/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      gador
-      OPNA2608
-    ];
-    mainProgram = "box86";
-    platforms = [
-      "i686-linux"
-      "armv7l-linux"
-      "powerpcle-linux"
-      "loongarch64-linux"
-      "mipsel-linux"
-    ];
-  };
-})
diff --git a/pkgs/by-name/bo/box86/package.nix b/pkgs/by-name/bo/box86/package.nix
new file mode 100644
index 000000000000..02c12c7d5306
--- /dev/null
+++ b/pkgs/by-name/bo/box86/package.nix
@@ -0,0 +1,114 @@
+{
+  buildPackages,
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  python3,
+  withDynarec ? stdenv.hostPlatform.isAarch32,
+  runCommand,
+  hello,
+  pkgsCross,
+  hello-x86_32 ? if stdenv.hostPlatform.isx86_32 then hello else pkgsCross.gnu32.hello,
+}:
+
+if stdenv.hostPlatform.is32bit then
+  # Currently only supported on specific archs
+  assert withDynarec -> stdenv.hostPlatform.isAarch32;
+
+  stdenv.mkDerivation (finalAttrs: {
+    pname = "box86";
+    version = "0.3.8";
+
+    src = fetchFromGitHub {
+      owner = "ptitSeb";
+      repo = "box86";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-/xeyb4NK5ZzPevlAjjSnc6JAmsmqnx3slaMfPLL9dYI=";
+    };
+
+    nativeBuildInputs = [
+      cmake
+      python3
+    ];
+
+    cmakeFlags = [
+      (lib.cmakeBool "NOGIT" true)
+
+      # Arch mega-option
+      (lib.cmakeBool "POWERPCLE" (stdenv.hostPlatform.isPower && stdenv.hostPlatform.isLittleEndian))
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isi686 [
+      # x86 has no arch-specific mega-option, manually enable the options that apply to it
+      (lib.cmakeBool "LD80BITS" true)
+      (lib.cmakeBool "NOALIGN" true)
+    ]
+    ++ [
+      # Arch dynarec
+      (lib.cmakeBool "ARM_DYNAREC" (withDynarec && stdenv.hostPlatform.isAarch))
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm 0755 box86 "$out/bin/box86"
+
+      runHook postInstall
+    '';
+
+    doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+    doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+    installCheckPhase = ''
+      runHook preInstallCheck
+
+      echo Checking if it works
+      $out/bin/box86 -v
+
+      echo Checking if Dynarec option was respected
+      $out/bin/box86 -v | grep ${lib.optionalString (!withDynarec) "-v"} Dynarec
+
+      runHook postInstallCheck
+    '';
+
+    passthru = {
+      # gitUpdater for local system, otherwise we're cross-compiling gitUpdater
+      updateScript = buildPackages.gitUpdater { rev-prefix = "v"; };
+      tests.hello =
+        runCommand "box86-test-hello" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
+          # There is no actual "Hello, world!" with any of the logging enabled, and with all logging disabled it's hard to
+          # tell what problems the emulator has run into.
+          ''
+            BOX86_NOBANNER=0 BOX86_LOG=1 box86 ${lib.getExe hello-x86_32} --version | tee $out
+          '';
+    };
+
+    meta = {
+      homepage = "https://box86.org/";
+      description = "Lets you run x86 Linux programs on non-x86 Linux systems";
+      changelog = "https://github.com/ptitSeb/box86/releases/tag/v${finalAttrs.version}";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        gador
+        guelakais
+        OPNA2608
+      ];
+      mainProgram = "box86";
+      platforms = [
+        "i686-linux"
+        "armv7l-linux"
+        "powerpcle-linux"
+        "loongarch64-linux"
+        "mipsel-linux"
+      ];
+    };
+  })
+else if stdenv.hostPlatform.isx86_64 then
+  pkgsCross.gnu32.callPackage ./package.nix { inherit hello-x86_32; }
+else if stdenv.hostPlatform.isAarch64 then
+  pkgsCross.armv7l-hf-multiplatform.callPackage ./package.nix { inherit hello-x86_32; }
+else if stdenv.hostPlatform.isRiscV64 then
+  pkgsCross.riscv32.callPackage ./package.nix { inherit hello-x86_32; }
+else
+  throw "Don't know 32-bit platform for cross from: ${stdenv.hostPlatform.stdenv}"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb49bc955cd5..57cf887087eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1068,23 +1068,6 @@ with pkgs;
     hello-x86_64 = if stdenv.hostPlatform.isx86_64 then hello else pkgsCross.gnu64.hello;
   };
 
-  box86 =
-    let
-      args = {
-        hello-x86_32 = if stdenv.hostPlatform.isx86_32 then hello else pkgsCross.gnu32.hello;
-      };
-    in
-    if stdenv.hostPlatform.is32bit then
-      callPackage ../applications/emulators/box86 args
-    else if stdenv.hostPlatform.isx86_64 then
-      pkgsCross.gnu32.callPackage ../applications/emulators/box86 args
-    else if stdenv.hostPlatform.isAarch64 then
-      pkgsCross.armv7l-hf-multiplatform.callPackage ../applications/emulators/box86 args
-    else if stdenv.hostPlatform.isRiscV64 then
-      pkgsCross.riscv32.callPackage ../applications/emulators/box86 args
-    else
-      throw "Don't know 32-bit platform for cross from: ${stdenv.hostPlatform.stdenv}";
-
   fceux-qt5 = fceux.override { ___qtVersion = "5"; };
   fceux-qt6 = fceux.override { ___qtVersion = "6"; };
 
