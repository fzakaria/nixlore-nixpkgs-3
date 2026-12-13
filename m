From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isaacsim: init at 6.2.0
Date: Sun, 13 Dec 2026 22:57:50 +0000
Message-ID: <602107.patch.1a06787c8380@nixpkgs.nixlore.dev>
In-Reply-To: <602107@nixpkgs.nixlore.dev>
References: <602107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602107/commits/1a06787c838096b0808d29e1a8acab289c5f6593
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Markus Jylhänkangas <markus@jylhis.com>
Co-authored-by: Bryan Honof <bryanhonof+nixpkgs@gmail.com>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/is/isaacsim/package.nix         | 241 +++++++++++++++++++
 pkgs/by-name/is/isaacsim/setup-ros-env.patch |  23 ++
 2 files changed, 264 insertions(+)
 create mode 100644 pkgs/by-name/is/isaacsim/package.nix
 create mode 100644 pkgs/by-name/is/isaacsim/setup-ros-env.patch

diff --git a/pkgs/by-name/is/isaacsim/package.nix b/pkgs/by-name/is/isaacsim/package.nix
new file mode 100644
index 000000000000..cbc60884b62c
--- /dev/null
+++ b/pkgs/by-name/is/isaacsim/package.nix
@@ -0,0 +1,241 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+
+  # nativeBuildInputs
+  unzip,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+
+  # runtime
+  addDriverRunpath,
+  bash,
+  coreutils,
+  dbus,
+  libGL,
+  libGLU,
+  libbsd,
+  libx11,
+  libxcrypt-legacy,
+  libxml2_13,
+  libxrandr,
+  libxt,
+  writeShellScriptBin,
+  xdg-terminal-exec,
+  zlib,
+
+  # `x-terminal-emulator` is a debianism that some Isaac Sim menus spawn
+  terminalCmd ? ''${lib.getExe xdg-terminal-exec} "$@"'',
+  extraLibs ? [ ],
+}:
+let
+  libraryPath = lib.makeLibraryPath (
+    [
+      stdenv.cc.cc.lib
+      addDriverRunpath.driverLink
+      dbus
+      libGL
+      libGLU
+      libbsd
+      libx11
+      # Isaac plugins link against libcrypt.so.1
+      libxcrypt-legacy
+      libxml2_13
+      libxrandr
+      libxt
+      zlib
+    ]
+    ++ extraLibs
+  );
+
+  binPath = lib.makeBinPath [
+    (writeShellScriptBin "x-terminal-emulator" terminalCmd)
+    # The setup scripts need realpath/dirname/head
+    coreutils
+  ];
+
+  # Entry points that need the runtime environment (LD_LIBRARY_PATH, Vulkan ICD, etc.)
+  kitBins = [
+    "kit/kit"
+  ];
+  pythonBins = [
+    "kit/python/bin/python3"
+    "kit/python/bin/python3.12"
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "isaacsim";
+  version = "6.2.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # NVIDIA does not publish the source of the Kit SDK nor of the ~500 Omniverse extensions the
+  # build pulls from their registry, so building https://github.com/isaac-sim/IsaacSim would only
+  # rebuild the Isaac-specific layer on top of the same prebuilt binaries.
+  src = fetchurl {
+    url = "https://downloads.isaacsim.nvidia.com/isaac-sim-standalone-${finalAttrs.version}-linux-x86_64.zip";
+    hash = "sha256-qsT5Bl821W9WplI5MXEPrT6pw+XusGe3gfpTCY/PGfI=";
+  };
+
+  # unzip exits with 1 (warning) because of an asset with a non-UTF-8 file name
+  unpackPhase = ''
+    runHook preUnpack
+    mkdir source
+    unzip -qq "$src" -d source || [ "$?" -le 1 ]
+    chmod -R u+w source
+    runHook postUnpack
+  '';
+  sourceRoot = "source";
+
+  patches = [
+    # Honor a user-provided ROS_DISTRO when setting up the bundled ROS 2 libraries
+    ./setup-ros-env.patch
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+    unzip
+  ];
+
+  # For patchShebangs
+  buildInputs = [
+    bash
+  ];
+
+  postPatch =
+    # Kit's portable mode keeps its caches, logs and data inside the (read-only) install dir.
+    # The kit wrappers pass `--portable-root`, but SimulationApp builds its own kit command line.
+    ''
+      substituteInPlace exts/isaacsim.simulation_app/isaacsim/simulation_app/simulation_app.py \
+        --replace-fail \
+          'args.append("--portable")' \
+          'args += ["--portable-root", os.environ["ISAACSIM_STATE_ROOT"]] if os.environ.get("ISAACSIM_STATE_ROOT") else ["--portable"]'
+    ''
+    # The archive ships all the extensions in extscache/. Kit would otherwise try to download
+    # missing ones there, which is in the read-only store.
+    + ''
+      for app in apps/*.kit; do
+        substituteInPlace "$app" \
+          --replace-quiet '# registryEnabled = false' 'registryEnabled = false'
+      done
+    ''
+    # Do not write a .desktop file into $XDG_DATA_HOME, we install one ourselves
+    + ''
+      substituteInPlace exts/isaacsim.app.setup/isaacsim/app/setup/extension.py \
+        --replace-fail \
+          'app_utils.create_desktop_icon(self._app, self._ext_manager, ext_id)' \
+          'pass'
+    '';
+
+  dontConfigure = true;
+  dontBuild = true;
+  # Prebuilt binaries: patchelf/strip over ~20GB of objects is slow and risks breaking them
+  dontPatchELF = true;
+  dontStrip = true;
+  # Only the top-level launchers are patched (see postFixup)
+  dontPatchShebangs = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share/isaacsim}
+    # Move instead of copying: the tree weighs ~20GB
+    shopt -s dotglob
+    mv -- * $out/share/isaacsim/
+    shopt -u dotglob
+
+    # Extension folders listed by the .kit files that the archive doesn't ship. Kit would try to
+    # create them in the read-only store, fall back to an empty path and then scan the
+    # current/portable root directory on every extension refresh (thousands of warnings).
+    mkdir -p $out/share/isaacsim/{extsUser,kit/exts,kit/extsPhysics}
+
+    install -Dm644 $out/share/isaacsim/data/icon/omni.isaac.sim.png \
+      $out/share/icons/hicolor/256x256/apps/isaacsim.png
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    root=$out/share/isaacsim
+
+    patchShebangs --host $root/*.sh
+  ''
+  # Only repoint the interpreter of the executables (~60 of them). Every library they then load
+  # inherits the Nix interpreter, so we don't need to touch the ~10k shared objects of the archive.
+  + ''
+    interpreter=$(cat $NIX_CC/nix-support/dynamic-linker)
+    find $root -type f -perm -u+x ! -name '*.so*' -print0 | while IFS= read -r -d "" exe; do
+      if [ "$(patchelf --print-interpreter "$exe" 2>/dev/null)" = /lib64/ld-linux-x86-64.so.2 ]; then
+        patchelf --set-interpreter "$interpreter" "$exe"
+      fi
+    done
+  ''
+  # Kit spawns the telemetry transmitter at startup. It would send usage data to NVIDIA.
+  + ''
+    for exe in "$root"/extscache/omni.kit.telemetry-*/omni.telemetry.transmitter/omni.telemetry.transmitter; do
+      ln -sf ${lib.getExe' coreutils "true"} "$exe"
+    done
+  ''
+  # Environment shared by every entry point
+  + ''
+    cat > $root/nix-env.sh <<EOF
+    export LD_LIBRARY_PATH="${libraryPath}\''${LD_LIBRARY_PATH:+:\$LD_LIBRARY_PATH}"
+    export PATH="${binPath}:\$PATH"
+    if [ -z "\''${VK_ICD_FILENAMES:-}" ] && [ -e ${addDriverRunpath.driverLink}/share/vulkan/icd.d/nvidia_icd.json ]; then
+      export VK_ICD_FILENAMES=${addDriverRunpath.driverLink}/share/vulkan/icd.d/nvidia_icd.json
+    fi
+    export ISAACSIM_STATE_ROOT="\''${ISAACSIM_STATE_ROOT:-\''${XDG_CACHE_HOME:-\$HOME/.cache}/isaacsim}"
+    mkdir -p "\$ISAACSIM_STATE_ROOT"
+    EOF
+
+    for exe in ${lib.escapeShellArgs kitBins}; do
+      wrapProgram "$root/$exe" \
+        --run "source $root/nix-env.sh" \
+        --append-flags '--portable-root "$ISAACSIM_STATE_ROOT"'
+    done
+    for exe in ${lib.escapeShellArgs pythonBins}; do
+      wrapProgram "$root/$exe" --run "source $root/nix-env.sh"
+    done
+  ''
+  # Wrappers (not symlinks), so that the scripts find their siblings through BASH_SOURCE.
+  # The environment must be set beforehand: python.sh LD_PRELOADs libcarb.so, which needs libstdc++.
+  + ''
+    makeWrapper $root/isaac-sim.sh $out/bin/isaacsim --run "source $root/nix-env.sh"
+    makeWrapper $root/isaac-sim.streaming.sh $out/bin/isaacsim-streaming --run "source $root/nix-env.sh"
+    makeWrapper $root/python.sh $out/bin/isaacsim-python --run "source $root/nix-env.sh"
+    makeWrapper $root/kit/kit $out/bin/isaacsim-kit
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "isaacsim";
+      desktopName = "Isaac Sim";
+      comment = finalAttrs.meta.description;
+      icon = "isaacsim";
+      exec = "isaacsim";
+      startupWMClass = "IsaacSim";
+      categories = [ "Development" ];
+    })
+  ];
+
+  meta = {
+    description = "Robotics simulation application built on NVIDIA Omniverse";
+    homepage = "https://developer.nvidia.com/isaac/sim";
+    downloadPage = "https://docs.isaacsim.omniverse.nvidia.com/${finalAttrs.version}/installation/download.html";
+    changelog = "https://docs.isaacsim.omniverse.nvidia.com/${finalAttrs.version}/overview/release_notes.html";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    # The Isaac Sim code is Apache-2.0, but the archive bundles the proprietary Kit SDK, extensions
+    # and assets, which are covered by the "Isaac Sim Additional Software and Materials License".
+    license = with lib.licenses; [
+      asl20
+      unfree
+    ];
+    teams = [ lib.teams.cuda ];
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "isaacsim";
+  };
+})
diff --git a/pkgs/by-name/is/isaacsim/setup-ros-env.patch b/pkgs/by-name/is/isaacsim/setup-ros-env.patch
new file mode 100644
index 000000000000..608c3779d463
--- /dev/null
+++ b/pkgs/by-name/is/isaacsim/setup-ros-env.patch
@@ -0,0 +1,23 @@
+--- a/setup_ros_env.sh
++++ b/setup_ros_env.sh
+@@ -37,16 +37,11 @@
+ if [ -z "$ROS_DISTRO" ]; then
+     # Set ROS distro based on Ubuntu version
+     export ROS_DISTRO="$DEFAULT_ROS_DISTRO"
+-    
+-    # Path to the ROS2 core extension
+-    BRIDGE_EXT_PATH="$ISAAC_SIM_ROOT/exts/isaacsim.ros2.core"
++fi
+ 
+-    # Update LD_LIBRARY_PATH to include the extension libraries
+-    if [ -n "$LD_LIBRARY_PATH" ]; then
+-        export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:$BRIDGE_EXT_PATH/$ROS_DISTRO/lib"
+-    else
+-        export LD_LIBRARY_PATH="$BRIDGE_EXT_PATH/$ROS_DISTRO/lib"
+-    fi
++BRIDGE_EXT_PATH="$ISAAC_SIM_ROOT/exts/isaacsim.ros2.core"
++if [ -d "$BRIDGE_EXT_PATH/$ROS_DISTRO/lib" ]; then
++    export LD_LIBRARY_PATH="${LD_LIBRARY_PATH:+$LD_LIBRARY_PATH:}$BRIDGE_EXT_PATH/$ROS_DISTRO/lib"
+ fi
+ 
+ # Set RMW implementation to FastDDS if not already set
