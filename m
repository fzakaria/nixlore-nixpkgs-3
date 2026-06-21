From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix{d,f,t}: migrate to by-name
Date: Sun, 21 Jun 2026 19:39:05 +0000
Message-ID: <534012.patch.fb92d250dc0b@nixpkgs.nixlore.dev>
In-Reply-To: <534012@nixpkgs.nixlore.dev>
References: <534012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534012/commits/fb92d250dc0b253a8b18e42a65e58a04711e6b17
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4
---
 pkgs/by-name/ni/nixd/package.nix              |  99 ++++++++++
 pkgs/by-name/ni/nixf/package.nix              |  75 ++++++++
 pkgs/by-name/ni/nixt/package.nix              |  73 ++++++++
 .../tools/language-servers/nixd/default.nix   | 175 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 247 insertions(+), 177 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixd/package.nix
 create mode 100644 pkgs/by-name/ni/nixf/package.nix
 create mode 100644 pkgs/by-name/ni/nixt/package.nix
 delete mode 100644 pkgs/development/tools/language-servers/nixd/default.nix

diff --git a/pkgs/by-name/ni/nixd/package.nix b/pkgs/by-name/ni/nixd/package.nix
new file mode 100644
index 000000000000..4bf79b18a1d5
--- /dev/null
+++ b/pkgs/by-name/ni/nixd/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  versionCheckHook,
+  gtest,
+  llvmPackages_21,
+  meson,
+  ninja,
+  nixVersions,
+  nix-update-script,
+  nixf,
+  nixt,
+  pkg-config,
+  testers,
+  python3,
+  libxml2,
+  zlib,
+}:
+
+let
+  llvmPackages = llvmPackages_21;
+  nixComponents = nixVersions.latest.libs;
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nixd";
+  version = "2.9.4";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "nixd";
+    tag = finalAttrs.version;
+    hash = "sha256-iBoajmSfgWQ7dJGrL8I2qgK+TsS1lDTnGSTo/qwsfbc=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/nixd";
+
+  mesonBuildType = "release";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  separateDebugInfo = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    python3
+    pkg-config
+    # Meson can use either llvm-config (which lives in libllvm.dev) or CMake to find LLVM
+    # Since finding LLVM via CMake is more fragile, prefer llvm-config
+    (lib.getDev llvmPackages.libllvm)
+  ];
+
+  # Required when cross compiling to make Meson find llvm-config-native
+  preConfigure = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+    export PATH="${lib.getDev llvmPackages.llvm}/bin:$PATH"
+  '';
+
+  buildInputs = [
+    nixComponents.nix-main
+    nixComponents.nix-expr
+    nixComponents.nix-cmd
+    nixComponents.nix-flake
+    nixf
+    nixt
+    llvmPackages.llvm
+    gtest
+    libxml2
+    zlib
+  ];
+
+  disallowedRequisites = [ (lib.getLib llvmPackages.llvm) ];
+
+  # See https://github.com/nix-community/nixd/issues/519
+  doCheck = false;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    description = "Feature-rich Nix language server interoperating with C++ nix";
+    homepage = "https://github.com/nix-community/nixd";
+    changelog = "https://github.com/nix-community/nixd/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [
+      inclyc
+      Ruixi-rebirth
+      aleksana
+    ];
+    mainProgram = "nixd";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/ni/nixf/package.nix b/pkgs/by-name/ni/nixf/package.nix
new file mode 100644
index 000000000000..7dbfef7fc88a
--- /dev/null
+++ b/pkgs/by-name/ni/nixf/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gtest,
+  meson,
+  mesonEmulatorHook,
+  ninja,
+  nixVersions,
+  pkg-config,
+  python3,
+  testers,
+}:
+
+let
+  nixComponents = nixVersions.latest.libs;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nixf";
+  version = "2.9.4";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "nixd";
+    tag = finalAttrs.version;
+    hash = "sha256-iBoajmSfgWQ7dJGrL8I2qgK+TsS1lDTnGSTo/qwsfbc=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/libnixf";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  mesonBuildType = "release";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  separateDebugInfo = true;
+
+  doCheck = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    python3
+    pkg-config
+  ]
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    mesonEmulatorHook
+  ];
+
+  buildInputs = [
+    nixComponents.nix-expr
+    gtest
+  ];
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = {
+    description = "Nix language frontend, parser & semantic analysis";
+    homepage = "https://github.com/nix-community/nixd";
+    changelog = "https://github.com/nix-community/nixd/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [
+      inclyc
+      Ruixi-rebirth
+      aleksana
+    ];
+    mainProgram = "nixf-tidy";
+    pkgConfigModules = [ "nixf" ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/ni/nixt/package.nix b/pkgs/by-name/ni/nixt/package.nix
new file mode 100644
index 000000000000..31d5298eb208
--- /dev/null
+++ b/pkgs/by-name/ni/nixt/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gtest,
+  meson,
+  ninja,
+  nixVersions,
+  pkg-config,
+  python3,
+  testers,
+}:
+
+let
+  nixComponents = nixVersions.latest.libs;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nixt";
+  version = "2.9.4";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "nixd";
+    tag = finalAttrs.version;
+    hash = "sha256-iBoajmSfgWQ7dJGrL8I2qgK+TsS1lDTnGSTo/qwsfbc=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/libnixt";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  mesonBuildType = "release";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  separateDebugInfo = true;
+
+  doCheck = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    python3
+    pkg-config
+  ];
+
+  buildInputs = [
+    nixComponents.nix-main
+    nixComponents.nix-expr
+    nixComponents.nix-cmd
+    nixComponents.nix-flake
+    gtest
+  ];
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = {
+    description = "Supporting library that wraps C++ nix";
+    homepage = "https://github.com/nix-community/nixd";
+    changelog = "https://github.com/nix-community/nixd/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [
+      inclyc
+      Ruixi-rebirth
+      aleksana
+    ];
+    pkgConfigModules = [ "nixt" ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
deleted file mode 100644
index a3328d14bf19..000000000000
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ /dev/null
@@ -1,175 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  versionCheckHook,
-  gtest,
-  llvmPackages_21,
-  meson,
-  mesonEmulatorHook,
-  ninja,
-  nixVersions,
-  nix-update-script,
-  nixd,
-  nixf,
-  nixt,
-  pkg-config,
-  testers,
-  python3,
-  libxml2,
-  zlib,
-}:
-
-let
-  llvmPackages = llvmPackages_21;
-  nixComponents = nixVersions.latest.libs;
-  common = rec {
-    version = "2.9.4";
-
-    src = fetchFromGitHub {
-      owner = "nix-community";
-      repo = "nixd";
-      tag = version;
-      hash = "sha256-iBoajmSfgWQ7dJGrL8I2qgK+TsS1lDTnGSTo/qwsfbc=";
-    };
-
-    nativeBuildInputs = [
-      meson
-      ninja
-      python3
-      pkg-config
-    ];
-
-    mesonBuildType = "release";
-
-    __structuredAttrs = true;
-    strictDeps = true;
-    separateDebugInfo = true;
-
-    doCheck = true;
-
-    meta = {
-      homepage = "https://github.com/nix-community/nixd";
-      changelog = "https://github.com/nix-community/nixd/releases/tag/${version}";
-      license = lib.licenses.lgpl3Plus;
-      maintainers = with lib.maintainers; [
-        inclyc
-        Ruixi-rebirth
-        aleksana
-      ];
-      platforms = lib.platforms.unix;
-    };
-  };
-in
-{
-  nixf = stdenv.mkDerivation (
-    common
-    // {
-      pname = "nixf";
-
-      sourceRoot = "${common.src.name}/libnixf";
-
-      outputs = [
-        "out"
-        "dev"
-      ];
-
-      nativeBuildInputs =
-        common.nativeBuildInputs
-        ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ mesonEmulatorHook ];
-
-      buildInputs = [
-        nixComponents.nix-expr
-        gtest
-      ];
-
-      passthru.tests.pkg-config = testers.testMetaPkgConfig nixf;
-
-      meta = common.meta // {
-        description = "Nix language frontend, parser & semantic analysis";
-        mainProgram = "nixf-tidy";
-        pkgConfigModules = [ "nixf" ];
-      };
-    }
-  );
-
-  nixt = stdenv.mkDerivation (
-    common
-    // {
-      pname = "nixt";
-
-      sourceRoot = "${common.src.name}/libnixt";
-
-      outputs = [
-        "out"
-        "dev"
-      ];
-
-      buildInputs = [
-        nixComponents.nix-main
-        nixComponents.nix-expr
-        nixComponents.nix-cmd
-        nixComponents.nix-flake
-        gtest
-      ];
-
-      passthru.tests.pkg-config = testers.testMetaPkgConfig nixt;
-
-      meta = common.meta // {
-        description = "Supporting library that wraps C++ nix";
-        pkgConfigModules = [ "nixt" ];
-      };
-    }
-  );
-
-  nixd = stdenv.mkDerivation (
-    common
-    // {
-      pname = "nixd";
-
-      sourceRoot = "${common.src.name}/nixd";
-
-      buildInputs = [
-        nixComponents.nix-main
-        nixComponents.nix-expr
-        nixComponents.nix-cmd
-        nixComponents.nix-flake
-        nixf
-        nixt
-        llvmPackages.llvm
-        gtest
-        libxml2
-        zlib
-      ];
-
-      nativeBuildInputs = common.nativeBuildInputs ++ [
-        # Meson can use either llvm-config (which lives in libllvm.dev) or CMake to find LLVM
-        # Since finding LLVM via CMake is more fragile, prefer llvm-config
-        (lib.getDev llvmPackages.libllvm)
-      ];
-
-      # Required when cross compiling to make Meson find llvm-config-native
-      preConfigure = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
-        export PATH="${lib.getDev llvmPackages.llvm}/bin:$PATH"
-      '';
-
-      disallowedRequisites = [ (lib.getLib llvmPackages.llvm) ];
-
-      # See https://github.com/nix-community/nixd/issues/519
-      doCheck = false;
-
-      doInstallCheck = true;
-      nativeInstallCheckInputs = [ versionCheckHook ];
-
-      passthru = {
-        updateScript = nix-update-script { };
-        tests.version = testers.testVersion { package = nixd; };
-      };
-
-      meta = common.meta // {
-        description = "Feature-rich Nix language server interoperating with C++ nix";
-        mainProgram = "nixd";
-      };
-    }
-  );
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2513ea78bce9..b5d40d959805 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4280,8 +4280,6 @@ with pkgs;
 
   ### DEVELOPMENT / TOOLS / LANGUAGE-SERVERS
 
-  inherit (callPackages ../development/tools/language-servers/nixd { }) nixf nixt nixd;
-
   antlr2 = callPackage ../development/tools/parsing/antlr/2.7.7.nix { };
   antlr3 = antlr3_5;
 
