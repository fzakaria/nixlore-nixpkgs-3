From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] {coolercontrold,coolercontrol-gui},nixos/coolercontrol: move to pkgs/by-name and modernize
Date: Sat, 19 Dec 2026 17:14:16 +0000
Message-ID: <604733.patch.a1ffd82d6666@nixpkgs.nixlore.dev>
In-Reply-To: <604733@nixpkgs.nixlore.dev>
References: <604733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604733/commits/a1ffd82d6666267663629ecd902fb56d7fa56852
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219171416.D0JJqQeY8gPkugfz5R5GlRDac6mtTasUH4RifQxmR8U@z>

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/programs/coolercontrol.nix      |   8 +-
 .../coolercontrol/coolercontrol-gui.nix       |  43 --------
 .../coolercontrol/coolercontrol-ui-data.nix   |  26 -----
 .../system/coolercontrol/coolercontrold.nix   |  92 ----------------
 .../system/coolercontrol/default.nix          |  38 -------
 pkgs/by-name/co/coolercontrol-gui/package.nix |  59 ++++++++++
 pkgs/by-name/co/coolercontrold/package.nix    | 101 ++++++++++++++++++
 pkgs/by-name/co/coolercontrold/ui.nix         |  47 ++++++++
 pkgs/top-level/aliases.nix                    |   5 +
 pkgs/top-level/all-packages.nix               |   2 -
 10 files changed, 216 insertions(+), 205 deletions(-)
 delete mode 100644 pkgs/applications/system/coolercontrol/coolercontrol-gui.nix
 delete mode 100644 pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix
 delete mode 100644 pkgs/applications/system/coolercontrol/coolercontrold.nix
 delete mode 100644 pkgs/applications/system/coolercontrol/default.nix
 create mode 100644 pkgs/by-name/co/coolercontrol-gui/package.nix
 create mode 100644 pkgs/by-name/co/coolercontrold/package.nix
 create mode 100644 pkgs/by-name/co/coolercontrold/ui.nix

diff --git a/nixos/modules/programs/coolercontrol.nix b/nixos/modules/programs/coolercontrol.nix
index e96c26026990..0e4ab27aaa5b 100644
--- a/nixos/modules/programs/coolercontrol.nix
+++ b/nixos/modules/programs/coolercontrol.nix
@@ -36,13 +36,13 @@ in
     lib.mkMerge [
       # Common
       {
-        environment.systemPackages = with pkgs.coolercontrol; [
-          coolercontrol-gui
+        environment.systemPackages = [
+          pkgs.coolercontrol-gui
         ];
 
         systemd = {
-          packages = with pkgs.coolercontrol; [
-            coolercontrold
+          packages = [
+            pkgs.coolercontrold
           ];
 
           # https://github.com/NixOS/nixpkgs/issues/81138
diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix b/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix
deleted file mode 100644
index b6eca346f14c..000000000000
--- a/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  cmake,
-  stdenv,
-  qt6,
-}:
-
-{
-  version,
-  src,
-  meta,
-}:
-
-stdenv.mkDerivation {
-  pname = "coolercontrol";
-  inherit version src;
-  sourceRoot = "${src.name}/coolercontrol";
-
-  nativeBuildInputs = [
-    cmake
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qt6.qtbase
-    qt6.qtwebengine
-  ];
-
-  postInstall = ''
-    install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl.desktop" -t "$out/share/applications/"
-    install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl.metainfo.xml" -t "$out/share/metainfo/"
-    install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl.png" -t "$out/share/icons/hicolor/256x256/apps/"
-    install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl-alert.png" -t "$out/share/icons/hicolor/256x256/apps/"
-    install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl.svg" -t "$out/share/icons/hicolor/scalable/apps/"
-    install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl-alert.svg" -t "$out/share/icons/hicolor/scalable/apps/"
-    install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl-symbolic.svg" -t "$out/share/icons/hicolor/symbolic/apps/"
-    install -Dm644 "${src}/packaging/metadata/org.coolercontrol.CoolerControl-alert-symbolic.svg" -t "$out/share/icons/hicolor/symbolic/apps/"
-  '';
-
-  meta = meta // {
-    description = "${meta.description} (GUI)";
-    mainProgram = "coolercontrol";
-  };
-}
diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix b/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix
deleted file mode 100644
index 3f4e4470ff9e..000000000000
--- a/pkgs/applications/system/coolercontrol/coolercontrol-ui-data.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ buildNpmPackage }:
-
-{
-  version,
-  src,
-  meta,
-}:
-
-buildNpmPackage {
-  pname = "coolercontrol-ui";
-  inherit version src;
-  sourceRoot = "${src.name}/coolercontrol-ui";
-
-  npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-9zwQjaXwuzYVzTaBbIyjs/N074byZlRNntxJC0mpziw=";
-
-  postBuild = ''
-    cp -r dist $out
-  '';
-
-  dontInstall = true;
-
-  meta = meta // {
-    description = "${meta.description} (UI data)";
-  };
-}
diff --git a/pkgs/applications/system/coolercontrol/coolercontrold.nix b/pkgs/applications/system/coolercontrol/coolercontrold.nix
deleted file mode 100644
index a19995f8d3ca..000000000000
--- a/pkgs/applications/system/coolercontrol/coolercontrold.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  testers,
-  hwdata,
-  pkg-config,
-  libdrm,
-  libglvnd,
-  vulkan-loader,
-  coolercontrol,
-  runtimeShell,
-  addDriverRunpath,
-  python3Packages,
-  liquidctl,
-  which,
-}:
-
-{
-  version,
-  src,
-  meta,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "coolercontrold";
-  inherit version src;
-  sourceRoot = "${src.name}/coolercontrold";
-
-  cargoHash = "sha256-2RJ1ZDQJ+j0sUhGaqEisiA3H3wEiz9l4CEYxzO6ktLg=";
-
-  buildInputs = [
-    hwdata
-    libdrm
-    libglvnd
-    vulkan-loader
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    addDriverRunpath
-    python3Packages.wrapPython
-  ];
-
-  pythonPath = [ liquidctl ];
-
-  postPatch = ''
-    # copy the frontend static resources to a directory for embedding
-    mkdir -p ui-build
-    cp -R ${coolercontrol.coolercontrol-ui-data}/* resources/app/
-
-    # Hardcode a shell
-    substituteInPlace cc-detect/src/shell_command.rs \
-      --replace-fail 'SHELL: &str = "/bin/sh"' 'SHELL: &str = "${runtimeShell}"'
-  '';
-
-  postInstall = ''
-    install -Dm444 "${src}/packaging/systemd/coolercontrold.service" -t "$out/lib/systemd/system"
-    substituteInPlace "$out/lib/systemd/system/coolercontrold.service" \
-      --replace-fail '/usr/bin' "$out/bin"
-  '';
-
-  postFixup = ''
-    addDriverRunpath "$out/bin/coolercontrold"
-
-    patchelf --add-rpath ${
-      lib.strings.makeLibraryPath [
-        # could instead patch out dynamic_loading for libdrm_amdgpu_sys in daemon/Cargo.toml,
-        # but we have to add other libraries to the search path anyway
-        libdrm
-
-        # Finding GPUs for stress-testing
-        libglvnd
-        vulkan-loader
-      ]
-    } $out/bin/coolercontrold
-
-    buildPythonPath "''${pythonPath[*]}"
-    wrapProgram "$out/bin/coolercontrold" \
-      --prefix PATH : ${lib.makeBinPath [ which ]} \
-      --prefix PATH : $program_PATH \
-      --prefix PYTHONPATH : $program_PYTHONPATH
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = coolercontrol.coolercontrold;
-  };
-
-  meta = meta // {
-    description = "${meta.description} (Main Daemon)";
-    mainProgram = "coolercontrold";
-  };
-}
diff --git a/pkgs/applications/system/coolercontrol/default.nix b/pkgs/applications/system/coolercontrol/default.nix
deleted file mode 100644
index 80aef8be95ea..000000000000
--- a/pkgs/applications/system/coolercontrol/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  fetchFromGitLab,
-  callPackage,
-}:
-
-let
-  version = "5.1.2";
-
-  src = fetchFromGitLab {
-    owner = "coolercontrol";
-    repo = "coolercontrol";
-    tag = version;
-    hash = "sha256-Av0By/DxdBh0n0Og9fho3X8yizpSu2Joe39iM2GyxPg=";
-  };
-
-  meta = {
-    description = "Monitor and control your cooling devices";
-    homepage = "https://gitlab.com/coolercontrol/coolercontrol";
-    license = lib.licenses.gpl3Plus;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-    maintainers = with lib.maintainers; [
-      codifryed
-    ];
-  };
-
-  applySharedDetails = drv: drv { inherit version src meta; };
-in
-{
-  coolercontrol-ui-data = applySharedDetails (callPackage ./coolercontrol-ui-data.nix { });
-
-  coolercontrold = applySharedDetails (callPackage ./coolercontrold.nix { });
-
-  coolercontrol-gui = applySharedDetails (callPackage ./coolercontrol-gui.nix { });
-}
diff --git a/pkgs/by-name/co/coolercontrol-gui/package.nix b/pkgs/by-name/co/coolercontrol-gui/package.nix
new file mode 100644
index 000000000000..a23a2bad6f96
--- /dev/null
+++ b/pkgs/by-name/co/coolercontrol-gui/package.nix
@@ -0,0 +1,59 @@
+# nixpkgs-update: no auto update
+{
+  stdenv,
+  cmake,
+  coolercontrold,
+  installShellFiles,
+  qt6,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit (coolercontrold) version src;
+
+  pname = "coolercontrol";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    installShellFiles
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtwebengine
+  ];
+
+  env.QT_QPA_PLATFORM = "offscreen";
+
+  postInstall = ''
+    install -Dm644 ../metadata/org.coolercontrol.CoolerControl.desktop -t $out/share/applications
+    install -Dm644 ../metadata/org.coolercontrol.CoolerControl.metainfo.xml -t $out/share/metainfo
+    install -Dm644 ../metadata/org.coolercontrol.CoolerControl{,-alert}.png -t $out/share/icons/hicolor/256x256/apps
+    install -Dm644 ../metadata/org.coolercontrol.CoolerControl{,-alert}.svg -t $out/share/icons/hicolor/scalable/apps
+    install -Dm644 ../metadata/org.coolercontrol.CoolerControl{,-alert}-symbolic.svg -t $out/share/icons/hicolor/symbolic/apps
+    installManPage ../man/coolercontrol.1
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  sourceRoot = "${finalAttrs.src.name}/coolercontrol";
+
+  versionCheckKeepEnvironment = [ "QT_QPA_PLATFORM" ];
+
+  meta = {
+    inherit (coolercontrold.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      platforms
+      ;
+    description = "Desktop application for monitoring and controlling cooling devices";
+    mainProgram = "coolercontrol";
+  };
+})
diff --git a/pkgs/by-name/co/coolercontrold/package.nix b/pkgs/by-name/co/coolercontrold/package.nix
new file mode 100644
index 000000000000..74961ffc716a
--- /dev/null
+++ b/pkgs/by-name/co/coolercontrold/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  fetchFromGitLab,
+  addDriverRunpath,
+  callPackage,
+  hwdata,
+  installShellFiles,
+  libdrm,
+  libglvnd,
+  liquidctl,
+  nix-update-script,
+  pkg-config,
+  python3Packages,
+  rustPlatform,
+  versionCheckHook,
+  vulkan-loader,
+  which,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "coolercontrold";
+  version = "5.1.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "coolercontrol";
+    repo = "coolercontrol";
+    tag = finalAttrs.version;
+    hash = "sha256-Av0By/DxdBh0n0Og9fho3X8yizpSu2Joe39iM2GyxPg=";
+  };
+
+  postPatch = ''
+    cp -r ${finalAttrs.passthru.ui}/* resources/app/
+  '';
+
+  nativeBuildInputs = [
+    addDriverRunpath
+    installShellFiles
+    pkg-config
+    python3Packages.wrapPython
+  ];
+
+  buildInputs = [ hwdata ];
+
+  cargoHash = "sha256-2RJ1ZDQJ+j0sUhGaqEisiA3H3wEiz9l4CEYxzO6ktLg=";
+
+  postInstall = ''
+    install -Dm444 systemd/coolercontrold.service -t $out/lib/systemd/system
+    substituteInPlace $out/lib/systemd/system/coolercontrold.service \
+      --replace-fail /usr/bin $out/bin
+    installManPage man/coolercontrold.8
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  # dlopen'd
+  postFixup = ''
+    addDriverRunpath $out/bin/coolercontrold
+    patchelf --add-rpath ${
+      lib.makeLibraryPath [
+        libdrm
+        libglvnd
+        vulkan-loader
+      ]
+    } $out/bin/coolercontrold
+
+    buildPythonPath "''${pythonPath[*]}"
+    wrapProgram $out/bin/coolercontrold \
+      --prefix PATH : "${lib.makeBinPath [ which ]}:$program_PATH" \
+      --prefix PYTHONPATH : "$program_PYTHONPATH"
+  '';
+
+  pythonPath = [ liquidctl ];
+
+  sourceRoot = "${finalAttrs.src.name}/coolercontrold";
+
+  passthru = {
+    ui = callPackage ./ui.nix { coolercontrold = finalAttrs.finalPackage; };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "ui"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Daemon for monitoring and controlling cooling devices";
+    homepage = "https://coolercontrol.org";
+    changelog = "https://gitlab.com/coolercontrol/coolercontrol/-/releases/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ codifryed ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "coolercontrold";
+  };
+})
diff --git a/pkgs/by-name/co/coolercontrold/ui.nix b/pkgs/by-name/co/coolercontrold/ui.nix
new file mode 100644
index 000000000000..2cc9933ce58f
--- /dev/null
+++ b/pkgs/by-name/co/coolercontrold/ui.nix
@@ -0,0 +1,47 @@
+{
+  buildNpmPackage,
+  coolercontrold,
+}:
+
+buildNpmPackage (finalAttrs: {
+  inherit (coolercontrold) version src;
+
+  pname = "coolercontrol-ui";
+
+  __structuredAttrs = true;
+
+  npmDepsHash = "sha256-9zwQjaXwuzYVzTaBbIyjs/N074byZlRNntxJC0mpziw=";
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    npm run test:unit -- run
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist $out
+
+    runHook postInstall
+  '';
+
+  npmDepsFetcherVersion = 2;
+
+  sourceRoot = "${finalAttrs.src.name}/coolercontrol-ui";
+
+  meta = {
+    inherit (coolercontrold.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      platforms
+      ;
+    description = "Web interface for the CoolerControl daemon";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a9f9f2667d28..6d5ba8a0e9e5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -654,6 +654,11 @@ mapAliases {
   cone = throw "cone has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
   connman-gtk = throw "'connman-gtk' has been removed because upstream is unmaintained and archived; consider an actively maintained ConnMan frontend instead."; # Added 2026-09-02
   connman-ncurses = throw "'connman-ncurses' has been removed due to lack of maintenance upstream."; # Added 2025-05-27
+  coolercontrol = {
+    coolercontrol-gui = warnAlias "'coolercontrol.coolercontrol-gui' has been renamed to 'coolercontrol-gui'" coolercontrol-gui;
+    coolercontrol-ui-data = warnAlias "'coolercontrol.coolercontrol-ui-data' has been renamed to 'coolercontrold.ui'" coolercontrold.ui;
+    coolercontrold = warnAlias "'coolercontrol.coolercontrold' has been renamed to 'coolercontrold'" coolercontrold;
+  }; # Added 2026-12-19
   copilot-cli = throw "'copilot-cli' was removed due to upstream end-of-life."; # Added 2026-05-11
   copilot-language-server-fhs = warnAlias "The package set `copilot-language-server-fhs` has been renamed to `copilot-language-server`." copilot-language-server; # Added 2025-09-07
   copper = throw "'copper' has been removed, as it was broken since 22.11"; # Added 2025-08-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 399c3cb87b32..8898e422323c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -324,8 +324,6 @@ with pkgs;
     practiceMod = true;
   };
 
-  coolercontrol = recurseIntoAttrs (callPackage ../applications/system/coolercontrol { });
-
   dhallDirectoryToNix = callPackage ../build-support/dhall/directory-to-nix.nix { };
 
   dhallPackageToNix = callPackage ../build-support/dhall/package-to-nix.nix { };
