From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmrs-gui: init at 2.3.0
Date: Sat, 12 Dec 2026 13:18:33 +0000
Message-ID: <601343.patch.8809c509e38f@nixpkgs.nixlore.dev>
In-Reply-To: <601343@nixpkgs.nixlore.dev>
References: <601343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601343/commits/8809c509e38f66b034991c86c68727ecde2f7152
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Description: Wayland friendly Rust frontend for NetworkManager
Link: https://github.com/freedesktop-rs/nmrs-gui

CC https://github.com/NixOS/nixpkgs/pull/467311 the previous attempt
It's based on GPUI now, previously it used to be made in GTK

Assisted-By: OpenCode (SubQ Savant 1.4)
---
 pkgs/by-name/nm/nmrs-gui/package.nix | 76 ++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/nm/nmrs-gui/package.nix

diff --git a/pkgs/by-name/nm/nmrs-gui/package.nix b/pkgs/by-name/nm/nmrs-gui/package.nix
new file mode 100644
index 000000000000..fdc84be7d847
--- /dev/null
+++ b/pkgs/by-name/nm/nmrs-gui/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  versionCheckHook,
+  nix-update-script,
+  fontconfig,
+  freetype,
+  libxkbcommon,
+  libxcb,
+  wayland,
+  vulkan-loader,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nmrs-gui";
+  version = "2.3.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "freedesktop-rs";
+    repo = "nmrs-gui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8zk6Okdhj5q5B6OB7Q1qH835f/BVsJCuIOz8Rx59nh8=";
+  };
+
+  cargoHash = "sha256-8YdnwWUWxKY8rT3Pje12AsXjDGKSPNTYTKbZPjMugLw=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    fontconfig
+    freetype
+    libxkbcommon
+    libxcb
+    wayland
+    vulkan-loader
+  ];
+
+  postInstall = ''
+    install -Dm644 nmrs.desktop -t $out/share/applications
+    install -Dm644 assets/nmrs.svg -t $out/share/icons/hicolor/scalable/apps
+    install -Dm644 nmrs-tray.service -t $out/lib/systemd/user
+    substituteInPlace $out/lib/systemd/user/nmrs-tray.service \
+      --replace-fail /usr/bin/nmrs-gui $out/bin/nmrs-gui
+  '';
+
+  postFixup = ''
+    # These are dlopen()ed at runtime
+    patchelf $out/bin/nmrs-gui \
+      --add-rpath ${lib.makeLibraryPath finalAttrs.buildInputs} \
+      --add-needed libvulkan.so.1 \
+      --add-needed libwayland-client.so.0 \
+      --add-needed libwayland-egl.so.1
+
+    patchelf --shrink-rpath $out/bin/nmrs-gui
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Wayland friendly Rust frontend for NetworkManager";
+    homepage = "https://github.com/freedesktop-rs/nmrs-gui";
+    changelog = "https://github.com/freedesktop-rs/nmrs-gui/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ johnrtitor ];
+    mainProgram = "nmrs-gui";
+  };
+})
