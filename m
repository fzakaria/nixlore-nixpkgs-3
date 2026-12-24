From: "MinzeKoi" <2762299675@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arcmd: init at 0.9.5
Date: Thu, 24 Dec 2026 05:04:42 +0000
Message-ID: <606779.patch.e22434cf9254@nixpkgs.nixlore.dev>
In-Reply-To: <606779@nixpkgs.nixlore.dev>
References: <606779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606779/commits/e22434cf92543f92eb97ccae73ab7c3d012673ed
X-GitHub-Login: MinzeKoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/ar/arcmd/package.nix | 159 ++++++++++++++++++++++++++++++
 1 file changed, 159 insertions(+)
 create mode 100644 pkgs/by-name/ar/arcmd/package.nix

diff --git a/pkgs/by-name/ar/arcmd/package.nix b/pkgs/by-name/ar/arcmd/package.nix
new file mode 100644
index 000000000000..ba3eef1b75fa
--- /dev/null
+++ b/pkgs/by-name/ar/arcmd/package.nix
@@ -0,0 +1,159 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  copyDesktopItems,
+  makeDesktopItem,
+  wrapGAppsHook4,
+  imagemagick,
+  cairo,
+  fontconfig,
+  gdk-pixbuf,
+  glib,
+  gsettings-desktop-schemas,
+  gtk4,
+  gtk4-layer-shell,
+  harfbuzz,
+  hicolor-icon-theme,
+  libepoxy,
+  libglvnd,
+  pango,
+  poppler_gi,
+  vulkan-loader,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "arcmd";
+  version = "0.9.5";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Ciao1019";
+    repo = "ArcMD";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sjqk+x67eUabw97823ulYbz+nSFyiNPrJyBJ8vw78hc=";
+  };
+
+  vendorHash = "sha256-MN4THKy29f21LejJadBJtBHO3utaKirAgKC6yBKqklg=";
+
+  env.CGO_ENABLED = 0;
+
+  subPackages = [ "cmd/arcmd" ];
+
+  tags = [
+    "mygo_nodownload"
+    "mygo_noinspector"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/egoist/mygo.production=1"
+    "-X github.com/egoist/mygo.packageName=ArcMD"
+    "-X github.com/egoist/mygo.packageVersion=${finalAttrs.version}"
+    "-X github.com/egoist/mygo.packageIdentifier=com.cizai.arcmd"
+    "-X github.com/egoist/mygo.packageFileExtensions=md,markdown,mdx,arcmd,excalidraw,pdf,epub,html,htm,mdz"
+  ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    imagemagick
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gsettings-desktop-schemas
+    gtk4
+    hicolor-icon-theme
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "arcmd";
+      desktopName = "ArcMD";
+      comment = "Native Markdown and rich-text editor";
+      exec = "arcmd %U";
+      icon = "arcmd";
+      categories = [ "Office" ];
+      startupWMClass = "arcmd";
+      terminal = false;
+      mimeTypes = [
+        "text/markdown"
+        "application/x-arcmd"
+        "application/vnd.excalidraw+json"
+        "application/pdf"
+        "application/epub+zip"
+        "text/html"
+        "application/vnd.mdzip"
+      ];
+    })
+  ];
+
+  postInstall = ''
+        for size in 256 512; do
+          install -d "$out/share/icons/hicolor/''${size}x''${size}/apps"
+          magick resources/icon.png -resize "''${size}x''${size}" "$out/share/icons/hicolor/''${size}x''${size}/apps/arcmd.png"
+        done
+
+        install -Dm644 /dev/stdin "$out/share/mime/packages/arcmd.xml" <<'EOF'
+    <?xml version="1.0" encoding="UTF-8"?>
+    <mime-info xmlns="http://www.freedesktop.org/standards/shared-mime-info">
+      <mime-type type="application/x-arcmd">
+        <comment>ArcMD Document</comment>
+        <glob pattern="*.arcmd"/>
+      </mime-type>
+      <mime-type type="application/vnd.excalidraw+json">
+        <comment>Excalidraw Whiteboard</comment>
+        <glob pattern="*.excalidraw"/>
+      </mime-type>
+      <mime-type type="application/vnd.mdzip">
+        <comment>MDZip Document</comment>
+        <glob pattern="*.mdz"/>
+      </mime-type>
+    </mime-info>
+    EOF
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          cairo
+          fontconfig
+          gdk-pixbuf
+          glib
+          gtk4
+          gtk4-layer-shell
+          harfbuzz
+          libepoxy
+          libglvnd
+          pango
+          poppler_gi
+          vulkan-loader
+        ]
+      }"
+    )
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  preVersionCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Native Markdown and rich-text editor built with MyGo";
+    homepage = "https://arcmd.wl.do";
+    changelog = "https://github.com/Ciao1019/ArcMD/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ MinzeKoi ];
+    mainProgram = "arcmd";
+    platforms = lib.platforms.linux;
+  };
+})
