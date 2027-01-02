From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cast-helper: init at 0.5.0
Date: Sat, 02 Jan 2027 12:25:29 +0000
Message-ID: <610529.patch.0e7d5d21c22b@nixpkgs.nixlore.dev>
In-Reply-To: <610529@nixpkgs.nixlore.dev>
References: <610529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610529/commits/0e7d5d21c22be78a585668e2792baa920655fcf4
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muntasir Mahmud <muntasir.joypurhat@gmail.com>
---
 pkgs/by-name/ca/cast-helper/package.nix | 86 +++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/ca/cast-helper/package.nix

diff --git a/pkgs/by-name/ca/cast-helper/package.nix b/pkgs/by-name/ca/cast-helper/package.nix
new file mode 100644
index 000000000000..a5440f2722b6
--- /dev/null
+++ b/pkgs/by-name/ca/cast-helper/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  buildGoModule,
+  doubletake,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+  gst_all_1,
+  libheif,
+  pipewire,
+  pulseaudio,
+  withAirPlay ? true,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "cast-helper";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "Conava";
+    repo = "cast-helper";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PSCB11cmcjnR2LNi/5mTRFKbBk0MB89m4y5ul6PplG4=";
+  };
+
+  vendorHash = "sha256-JdnJBwV2DHo/1EZ5v6bxC1JK/5PUIZeRmjroMnZrQoQ=";
+
+  env.CGO_ENABLED = "0";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  # The tests need GStreamer and a network.
+  doCheck = false;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # GStreamer is loaded at run time (purego), so the binary needs to find its
+  # libraries and plugins, and the tools it calls, without help from the system.
+  # NVIDIA's libraries come with the system's driver, so they are searched last.
+  postInstall = ''
+    wrapProgram $out/bin/cast-helper \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          gst_all_1.gstreamer
+          gst_all_1.gst-plugins-base
+        ]
+      } \
+      --suffix LD_LIBRARY_PATH : /run/opengl-driver/lib \
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${
+        lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
+          gst_all_1.gstreamer
+          gst_all_1.gst-plugins-base
+          gst_all_1.gst-plugins-good
+          gst_all_1.gst-plugins-bad
+          gst_all_1.gst-libav
+          pipewire
+        ]
+      } \
+      --prefix PATH : ${
+        lib.makeBinPath (
+          [
+            gst_all_1.gstreamer
+            pipewire
+            pulseaudio
+            libheif
+          ]
+          ++ lib.optional withAirPlay doubletake
+        )
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Cast a Linux desktop to Chromecast and AirPlay devices, and media to DLNA and Sonos devices";
+    homepage = "https://github.com/Conava/cast-helper";
+    changelog = "https://github.com/Conava/cast-helper/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ MuntasirSZN ];
+    mainProgram = "cast-helper";
+    platforms = lib.platforms.linux;
+  };
+})
