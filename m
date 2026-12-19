From: "iceyio" <136171343+iceyio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ryzen-power-manager: init at 2.3.3
Date: Sat, 19 Dec 2026 16:27:58 +0000
Message-ID: <604720.patch.44a4459b54ce@nixpkgs.nixlore.dev>
In-Reply-To: <604720@nixpkgs.nixlore.dev>
References: <604720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604720/commits/44a4459b54cecbc3a5f0115320d10c9bdf9e61ec
X-GitHub-Login: iceyio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../ry/ryzen-power-manager/package.nix        | 83 +++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/ry/ryzen-power-manager/package.nix

diff --git a/pkgs/by-name/ry/ryzen-power-manager/package.nix b/pkgs/by-name/ry/ryzen-power-manager/package.nix
new file mode 100644
index 000000000000..dc97b79cd4d8
--- /dev/null
+++ b/pkgs/by-name/ry/ryzen-power-manager/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  ryzenadj,
+  libGL,
+  libxkbcommon,
+  wayland,
+  vulkan-loader,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+  nixosTests,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ryzen-power-manager";
+  version = "2.3.3";
+
+  src = fetchFromGitHub {
+    owner = "iceyio";
+    repo = "ryzen-power-manager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GOmebs3ZX0S9RQ+zoiogN6LyBbLDrgF28KbfYhQDqTw=";
+  };
+
+  cargoHash = "sha256-oUxXMU4m1lPf1Ejix2ZWgiOEHOmm1QEH7lpvRzUCo6s=";
+
+  __structuredAttrs = true;
+
+  # tdpd and tdp-gui look for ryzenadj where the upstream .deb and .rpm bundle it.
+  # The units and the polkit action name /usr/bin.
+  postPatch = ''
+    substituteInPlace crates/tdp-core/src/lib.rs \
+      --replace-fail '"/usr/libexec/ryzen-power-manager/ryzenadj"' '"${lib.getExe ryzenadj}"'
+    substituteInPlace packaging/tdpd.service packaging/tdp-tray.service \
+      packaging/io.github.iceyio.ryzen-power-manager.policy \
+      --replace-fail /usr/bin/ $out/bin/
+  '';
+
+  postInstall = ''
+    install -Dm644 packaging/tdpd.service -t $out/lib/systemd/system
+    install -Dm644 packaging/tdp-tray.service -t $out/lib/systemd/user
+    install -Dm644 packaging/config.toml -t $out/share/ryzen-power-manager
+    # The NixOS module links it into /etc/xdg/autostart when the tray is enabled.
+    install -Dm644 packaging/tdp-tray.desktop -t $out/share/ryzen-power-manager
+    install -Dm644 packaging/tdp-gui.desktop -t $out/share/applications
+    install -Dm644 packaging/io.github.iceyio.ryzen-power-manager.policy -t $out/share/polkit-1/actions
+    install -Dm644 crates/tdp-tray/assets/ryzen-power-manager.png -t $out/share/icons/hicolor/256x256/apps
+  '';
+
+  # tdp-gui loads its windowing and graphics libraries at run time.
+  postFixup = ''
+    patchelf --add-rpath ${
+      lib.makeLibraryPath [
+        libGL
+        libxkbcommon
+        wayland
+        vulkan-loader
+        libx11
+        libxcursor
+        libxi
+        libxrandr
+      ]
+    } $out/bin/tdp-gui
+  '';
+
+  passthru.tests.nixos = nixosTests.ryzen-power-manager;
+
+  meta = {
+    description = "Power limits, tray and settings window for AMD Ryzen mobile APUs";
+    homepage = "https://github.com/iceyio/ryzen-power-manager";
+    changelog = "https://github.com/iceyio/ryzen-power-manager/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ iceyio ];
+    mainProgram = "tdpctl";
+    platforms = [ "x86_64-linux" ];
+  };
+})
