From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] app-manager: init at 4.0.0-beta7
Date: Fri, 27 Nov 2026 15:31:16 +0000
Message-ID: <594228.patch.29d52326b436@nixpkgs.nixlore.dev>
In-Reply-To: <594228@nixpkgs.nixlore.dev>
References: <594228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594228/commits/29d52326b43663445606b79158266c42761db988
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/app-manager/package.nix | 133 ++++++++++++++++++++++++
 1 file changed, 133 insertions(+)
 create mode 100644 pkgs/by-name/ap/app-manager/package.nix

diff --git a/pkgs/by-name/ap/app-manager/package.nix b/pkgs/by-name/ap/app-manager/package.nix
new file mode 100644
index 000000000000..b81bc6b06ac3
--- /dev/null
+++ b/pkgs/by-name/ap/app-manager/package.nix
@@ -0,0 +1,133 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  gettext,
+  wayland-scanner,
+  desktop-file-utils,
+  wrapGAppsHook4,
+  makeWrapper,
+  gtk4,
+  libadwaita,
+  glib,
+  glib-networking,
+  json-glib,
+  libgee,
+  libsoup_3,
+  libsecret,
+  gnutls,
+  libseccomp,
+  wayland,
+  squashfs-tools,
+  squashfuse,
+  dwarfs,
+  zsync-rs,
+  appimage-thumbnailer,
+  bubblewrap,
+  xdg-dbus-proxy,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "app-manager";
+  version = "4.0.0-beta7";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "kem-a";
+    repo = "AppManager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3RYtOu6xKpO/gkgvLbDmOi/7w1RV6R0+ZH/Z1CvyLoM=";
+  };
+
+  # Autostart, sandbox Exec lines, and child processes must launch the wrapper,
+  # not the `.app-manager-wrapped` binary that lacks its environment.
+  # https://github.com/kem-a/AppManager/pull/259
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/kem-a/AppManager/pull/259.patch";
+      hash = "sha256-/3ZwmE1w5aZptPtZCySzEKX/8iXhHWCSgL0e8tX+ilw=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    vala
+    gettext
+    wayland-scanner
+    desktop-file-utils
+    wrapGAppsHook4
+    makeWrapper
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    glib
+    glib-networking
+    json-glib
+    libgee
+    libsoup_3
+    libsecret
+    gnutls
+    # Sandbox hardening.
+    libseccomp
+    wayland
+  ];
+
+  mesonFlags = [
+    # Use the tools packaged in nixpkgs instead of downloading/building copies.
+    "-Dbundle_dwarfs=false"
+    "-Dbundle_zsync=false"
+    "-Dbundle_unsquashfs=false"
+    "-Dbundle_squashfuse=false"
+    # Build all optional sandbox hardening.
+    "-Dseccomp=enabled"
+    "-Dwayland_security_context=enabled"
+  ];
+
+  dontWrapGApps = true;
+
+  # Expose appimage-thumbnailer's descriptor on app-manager's share directory;
+  # the binary it points at lives inside the appimage-thumbnailer store path.
+  postInstall = ''
+    mkdir -p $out/share/thumbnailers
+    ln -s ${appimage-thumbnailer}/share/thumbnailers/appimage-thumbnailer.thumbnailer \
+      $out/share/thumbnailers/appimage-thumbnailer.thumbnailer
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/app-manager \
+      "''${gappsWrapperArgs[@]}" \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          squashfs-tools # unsquashfs
+          squashfuse # squashfuse
+          dwarfs # dwarfsextract, dwarfs
+          zsync-rs # zsync-rs
+          appimage-thumbnailer # appimage-thumbnailer
+          bubblewrap # bwrap
+          xdg-dbus-proxy # xdg-dbus-proxy
+          gtk4 # gtk4-update-icon-cache
+          desktop-file-utils # update-desktop-database
+        ]
+      }:/run/wrappers/bin"
+  '';
+
+  meta = {
+    description = "AppImage installer and manager with a macOS-style drag-and-drop interface";
+    homepage = "https://github.com/kem-a/AppManager";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ MuntasirSZN ];
+    platforms = lib.platforms.linux;
+    mainProgram = "app-manager";
+  };
+})
