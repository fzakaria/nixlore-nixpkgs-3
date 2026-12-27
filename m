From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ludo: init at 0.22.5
Date: Sun, 27 Dec 2026 12:44:30 +0000
Message-ID: <608031.patch.41f38f924d41@nixpkgs.nixlore.dev>
In-Reply-To: <608031@nixpkgs.nixlore.dev>
References: <608031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608031/commits/41f38f924d41c25478d06ab340675822e1f28d1c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../configurable-directories.patch            | 86 ++++++++++++++++++
 pkgs/by-name/lu/ludo-unwrapped/package.nix    | 88 +++++++++++++++++++
 pkgs/by-name/lu/ludo/package.nix              | 64 ++++++++++++++
 3 files changed, 238 insertions(+)
 create mode 100644 pkgs/by-name/lu/ludo-unwrapped/configurable-directories.patch
 create mode 100644 pkgs/by-name/lu/ludo-unwrapped/package.nix
 create mode 100644 pkgs/by-name/lu/ludo/package.nix

diff --git a/pkgs/by-name/lu/ludo-unwrapped/configurable-directories.patch b/pkgs/by-name/lu/ludo-unwrapped/configurable-directories.patch
new file mode 100644
index 000000000000..554888bb8e72
--- /dev/null
+++ b/pkgs/by-name/lu/ludo-unwrapped/configurable-directories.patch
@@ -0,0 +1,86 @@
+diff --git a/settings/defaults.go b/settings/defaults.go
+index 9c73c97..a68d33b 100644
+--- a/settings/defaults.go
++++ b/settings/defaults.go
+@@ -1,11 +1,21 @@
+ package settings
+ 
+ import (
++	"os"
+ 	"path/filepath"
+ 	"os/user"
+ 	"github.com/adrg/xdg"
+ )
+ 
++// envOr returns the value of an environment variable, or a fallback if it is
++// not set
++func envOr(key, fallback string) string {
++	if v := os.Getenv(key); v != "" {
++		return v
++	}
++	return fallback
++}
++
+ func defaultSettings() Settings {
+ 	usr, _ := user.Current()
+ 	return Settings{
+@@ -62,9 +72,9 @@ func defaultSettings() Settings {
+ 			"Sony - PlayStation":                             playstationCore,
+ 		},
+ 		FileDirectory:        usr.HomeDir,
+-		CoresDirectory:       "./cores",
+-		AssetsDirectory:      "./assets",
+-		DatabaseDirectory:    "./database",
++		CoresDirectory:       envOr("LUDO_CORES_DIR", "./cores"),
++		AssetsDirectory:      envOr("LUDO_ASSETS_DIR", "./assets"),
++		DatabaseDirectory:    envOr("LUDO_DATABASE_DIR", "./database"),
+ 		SavestatesDirectory:  filepath.Join(xdg.DataHome, "ludo", "savestates"),
+ 		SavefilesDirectory:   filepath.Join(xdg.DataHome, "ludo", "savefiles"),
+ 		ScreenshotsDirectory: filepath.Join(xdg.DataHome, "ludo", "screenshots"),
+diff --git a/settings/settings.go b/settings/settings.go
+index c0bb260..f251d11 100644
+--- a/settings/settings.go
++++ b/settings/settings.go
+@@ -37,9 +37,9 @@ type Settings struct {
+ 	CoreForPlaylist map[string]string `hide:"always" toml:"core_for_playlist"`
+ 
+ 	FileDirectory        string `hide:"ludos" toml:"files_dir" label:"Files Directory" fmt:"%s" widget:"dir"`
+-	CoresDirectory       string `hide:"ludos" toml:"cores_dir" label:"Cores Directory" fmt:"%s" widget:"dir"`
+-	AssetsDirectory      string `hide:"ludos" toml:"assets_dir" label:"Assets Directory" fmt:"%s" widget:"dir"`
+-	DatabaseDirectory    string `hide:"ludos" toml:"database_dir" label:"Database Directory" fmt:"%s" widget:"dir"`
++	CoresDirectory       string `hide:"ludos" toml:"cores_dir,omitempty" label:"Cores Directory" fmt:"%s" widget:"dir"`
++	AssetsDirectory      string `hide:"ludos" toml:"assets_dir,omitempty" label:"Assets Directory" fmt:"%s" widget:"dir"`
++	DatabaseDirectory    string `hide:"ludos" toml:"database_dir,omitempty" label:"Database Directory" fmt:"%s" widget:"dir"`
+ 	SavestatesDirectory  string `hide:"ludos" toml:"savestates_dir" label:"Savestates Directory" fmt:"%s" widget:"dir"`
+ 	SavefilesDirectory   string `hide:"ludos" toml:"savefiles_dir" label:"Savefiles Directory" fmt:"%s" widget:"dir"`
+ 	ScreenshotsDirectory string `hide:"ludos" toml:"screenshots_dir" label:"Screenshots Directory" fmt:"%s" widget:"dir"`
+@@ -79,6 +79,7 @@ func Load() error {
+ 		if err != nil {
+ 			return err
+ 		}
++		Defaults = Current
+ 	}
+ 
+ 	b, err := os.ReadFile(filepath.Join(xdg.ConfigHome, "ludo", "settings.toml"))
+@@ -104,7 +105,20 @@ func Save() error {
+ 		return err
+ 	}
+ 
+-	b, err := toml.Marshal(Current)
++	// Don't save the location of the files installed with Ludo unless the user
++	// changed it, as it can be different after an update
++	saved := Current
++	if saved.CoresDirectory == Defaults.CoresDirectory {
++		saved.CoresDirectory = ""
++	}
++	if saved.AssetsDirectory == Defaults.AssetsDirectory {
++		saved.AssetsDirectory = ""
++	}
++	if saved.DatabaseDirectory == Defaults.DatabaseDirectory {
++		saved.DatabaseDirectory = ""
++	}
++
++	b, err := toml.Marshal(saved)
+ 	if err != nil {
+ 		return err
+ 	}
diff --git a/pkgs/by-name/lu/ludo-unwrapped/package.nix b/pkgs/by-name/lu/ludo-unwrapped/package.nix
new file mode 100644
index 000000000000..71dbd1ac6053
--- /dev/null
+++ b/pkgs/by-name/lu/ludo-unwrapped/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  libGL,
+  libx11,
+  libxcursor,
+  libxi,
+  libxinerama,
+  libxkbcommon,
+  libxrandr,
+  libxxf86vm,
+  nix-update-script,
+  openal,
+  pkg-config,
+  wayland,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ludo-unwrapped";
+  version = "0.22.5";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "ludo";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-S2hyPhnQrIMOl75QcIhg4QPqbQ/F2TPzLNd9yfRiirU=";
+  };
+
+  patches = [
+    # Let the wrapper set the cores, assets and database directories, and keep
+    # store paths out of the user's settings.
+    ./configurable-directories.patch
+  ];
+
+  # The vendor directory lacks C headers of the bundled GLFW
+  proxyVendor = true;
+  vendorHash = "sha256-wwocDOxlBFB+X55KQwPheGBzv5FXzRBVibXYbpD4nJE=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    libGL
+    libx11
+    libxcursor
+    libxi
+    libxinerama
+    libxkbcommon
+    libxrandr
+    libxxf86vm
+    openal
+    wayland
+  ];
+
+  ldflags = [ "-s" ];
+
+  checkFlags = [
+    # Load a prebuilt core (x86_64 only on Linux), and one needs a display
+    "-skip=^Test_coreLoad(Game)?$"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/ludo
+    cp -r assets database $out/share/ludo
+    install -Dm644 pkg/ludo.desktop -t $out/share/applications
+    install -Dm644 assets/icon.svg $out/share/icons/hicolor/scalable/apps/ludo.svg
+  '';
+
+  passthru.updateScript = nix-update-script {
+    # Skip test releases such as v0.22.5-pacing-test
+    extraArgs = [ "--version-regex=^v([0-9.]+)$" ];
+  };
+
+  meta = {
+    description = "Minimalist frontend for libretro emulator cores";
+    homepage = "https://ludo.libretro.com";
+    changelog = "https://github.com/libretro/ludo/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    teams = [ lib.teams.libretro ];
+    mainProgram = "ludo";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/lu/ludo/package.nix b/pkgs/by-name/lu/ludo/package.nix
new file mode 100644
index 000000000000..ad2866e8c6ab
--- /dev/null
+++ b/pkgs/by-name/lu/ludo/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenvNoCC,
+  desktopToDarwinBundle,
+  libretro,
+  ludo,
+  ludo-unwrapped,
+  makeBinaryWrapper,
+  cores ? [ ],
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "ludo";
+  inherit (ludo-unwrapped) version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [ desktopToDarwinBundle ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/ludo $out/share
+    ln -s ${ludo-unwrapped}/share/{applications,icons} $out/share
+    ${lib.concatMapStringsSep "\n" (core: "ln -s ${core}${core.libretroCore}/* $out/lib/ludo") cores}
+
+    makeWrapper ${lib.getExe ludo-unwrapped} $out/bin/ludo \
+      --set-default LUDO_ASSETS_DIR ${ludo-unwrapped}/share/ludo/assets \
+      --set-default LUDO_CORES_DIR $out/lib/ludo \
+      --set-default LUDO_DATABASE_DIR ${ludo-unwrapped}/share/ludo/database
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit cores;
+    unwrapped = ludo-unwrapped;
+    # Example: ludo.withCores (cores: [ cores.mgba cores.snes9x ])
+    # The cores' RetroArch launchers are of no use here
+    withCores =
+      selectCores:
+      ludo.override {
+        cores = map (core: core.overrideAttrs { includeRetroArch = false; }) (selectCores libretro);
+      };
+  };
+
+  meta = {
+    inherit (ludo-unwrapped.meta)
+      changelog
+      description
+      homepage
+      license
+      mainProgram
+      teams
+      platforms
+      ;
+  };
+}
