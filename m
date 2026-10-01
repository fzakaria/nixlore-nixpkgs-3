From: "Izuna Seikatsu" <izuna.seikatsu@ccbluex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] liquidlauncher: init at 0.7.0
Date: Thu, 01 Oct 2026 16:19:10 +0000
Message-ID: <569083.patch.1fd102b9224e@nixpkgs.nixlore.dev>
In-Reply-To: <569083@nixpkgs.nixlore.dev>
References: <569083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569083/commits/1fd102b9224ebd833fea79c5aafe136889bf7881
X-GitHub-Login: 1zun4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261001161910.JzUq1DJzJ2VAH_CsswPiKQa4dInhVMLV2_tPs12gL00@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/liquidlauncher/package.nix | 95 ++++++++++++++++++++++
 1 file changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/li/liquidlauncher/package.nix

diff --git a/pkgs/by-name/li/liquidlauncher/package.nix b/pkgs/by-name/li/liquidlauncher/package.nix
new file mode 100644
index 000000000000..3b2580fcf8c2
--- /dev/null
+++ b/pkgs/by-name/li/liquidlauncher/package.nix
@@ -0,0 +1,95 @@
+{
+  buildFHSEnv,
+  liquidlauncher-unwrapped,
+}:
+
+# The launcher runs the JRE, LWJGL natives and LiquidBounce's CEF it downloads at runtime
+buildFHSEnv {
+  pname = "liquidlauncher";
+  inherit (liquidlauncher-unwrapped) version;
+
+  targetPkgs =
+    pkgs:
+    [ liquidlauncher-unwrapped ]
+    ++ (with pkgs; [
+      zlib
+
+      # glfw
+      libGL
+      libx11
+      libxcursor
+      libxext
+      libxi
+      libxrandr
+      libxxf86vm
+      libxkbcommon
+      wayland
+      libdecor
+
+      # openal
+      alsa-lib
+      libpulseaudio
+      pipewire
+
+      # oshi
+      udev
+
+      # narrator
+      flite
+
+      # Minecraft tries Vulkan before OpenGL
+      vulkan-loader
+
+      # Sodium finds the graphics adapter with lspci
+      pciutils
+
+      # AWT, which LiquidBounce renders its fonts with
+      fontconfig
+      libxrender
+
+      # CEF
+      at-spi2-atk
+      cairo
+      cups
+      dbus
+      expat
+      glib
+      gtk3
+      libdrm
+      libgbm
+      libxcb
+      libxcomposite
+      libxdamage
+      libxfixes
+      libxscrnsaver
+      libxshmfence
+      libxtst
+      nspr
+      nss
+      pango
+    ]);
+
+  runScript = "liquidlauncher";
+
+  profile = ''
+    export LIQUIDLAUNCHER_SKIP_UPDATE=1
+  '';
+
+  extraInstallCommands = ''
+    mkdir -p $out/share
+    ln -s ${liquidlauncher-unwrapped}/share/applications $out/share
+    ln -s ${liquidlauncher-unwrapped}/share/icons $out/share
+  '';
+
+  meta = {
+    inherit (liquidlauncher-unwrapped.meta)
+      description
+      homepage
+      changelog
+      license
+      maintainers
+      mainProgram
+      platforms
+      ;
+  };
+}
