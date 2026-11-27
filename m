From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] app-manager: init at 4.0.0-beta7
Date: Fri, 27 Nov 2026 15:31:16 +0000
Message-ID: <594228.patch.aeb7add9dc33@nixpkgs.nixlore.dev>
In-Reply-To: <594228@nixpkgs.nixlore.dev>
References: <594228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594228/commits/aeb7add9dc33abc60d291109035d24cc7da7e50f
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/app-manager/package.nix | 125 ++++++++++++++++++++++++
 1 file changed, 125 insertions(+)
 create mode 100644 pkgs/by-name/ap/app-manager/package.nix

diff --git a/pkgs/by-name/ap/app-manager/package.nix b/pkgs/by-name/ap/app-manager/package.nix
new file mode 100644
index 000000000000..44ad93444aaa
--- /dev/null
+++ b/pkgs/by-name/ap/app-manager/package.nix
@@ -0,0 +1,125 @@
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
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/kem-a/AppManager/commit/e014652dfacc7ffd2e872a402656fe10724639ab.patch";
+      hash = "sha256-qz/t+uZIwQpjXEWPDk5SeL4/PmHBLdrcsm/uiwTXQCs=";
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
+    libseccomp
+    wayland
+  ];
+
+  mesonFlags = [
+    "-Dbundle_dwarfs=false"
+    "-Dbundle_zsync=false"
+    "-Dbundle_unsquashfs=false"
+    "-Dbundle_squashfuse=false"
+    "-Dseccomp=enabled"
+    "-Dwayland_security_context=enabled"
+  ];
+
+  dontWrapGApps = true;
+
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
+          squashfs-tools
+          squashfuse
+          dwarfs
+          zsync-rs
+          appimage-thumbnailer
+          bubblewrap
+          xdg-dbus-proxy
+          gtk4
+          desktop-file-utils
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
