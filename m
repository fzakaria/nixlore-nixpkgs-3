From: "MinzeKoi" <2762299675@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arcmd: init at 0.9.5
Date: Thu, 24 Dec 2026 05:04:42 +0000
Message-ID: <606779.patch.b942f93c5118@nixpkgs.nixlore.dev>
In-Reply-To: <606779@nixpkgs.nixlore.dev>
References: <606779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606779/commits/b942f93c51182236d0264aae6d1363a477ecd5b9
X-GitHub-Login: MinzeKoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini Neon + Gemini Helium)
---
 .../ar/arcmd/fontconfig-system-fonts.patch    |  94 +++++++++
 pkgs/by-name/ar/arcmd/package.nix             | 180 ++++++++++++++++++
 2 files changed, 274 insertions(+)
 create mode 100644 pkgs/by-name/ar/arcmd/fontconfig-system-fonts.patch
 create mode 100644 pkgs/by-name/ar/arcmd/package.nix

diff --git a/pkgs/by-name/ar/arcmd/fontconfig-system-fonts.patch b/pkgs/by-name/ar/arcmd/fontconfig-system-fonts.patch
new file mode 100644
index 000000000000..811bcda18206
--- /dev/null
+++ b/pkgs/by-name/ar/arcmd/fontconfig-system-fonts.patch
@@ -0,0 +1,94 @@
+--- a/internal/pdf/fonts.go
++++ b/internal/pdf/fonts.go
+@@ -6,6 +6,7 @@
+ 	"fmt"
+ 	"io"
+ 	"os"
++	"os/exec"
+ 	"path/filepath"
+ 	"runtime"
+ 	"sort"
+@@ -138,26 +139,44 @@
+ 
+ 		seen := make(map[string]bool)
+ 		var out []fontCandidate
++		addFont := func(p string, fallbackCJK bool) {
++			p = strings.TrimSpace(p)
++			if p == "" || seen[p] {
++				return
++			}
++			ext := strings.ToLower(filepath.Ext(p))
++			if ext != ".ttf" && ext != ".otf" && ext != ".ttc" {
++				return
++			}
++			if cand, ok := classifyFontFile(p); ok {
++				seen[p] = true
++				out = append(out, cand)
++			} else if fallbackCJK {
++				seen[p] = true
++				out = append(out, fontCandidate{path: p, family: FontSans, cjk: true, score: 70})
++			}
++		}
+ 		for _, dir := range dirs {
+ 			_ = filepath.WalkDir(dir, func(p string, d os.DirEntry, err error) error {
+ 				if err != nil || d.IsDir() {
+ 					return nil
+ 				}
+-				ext := strings.ToLower(filepath.Ext(d.Name()))
+-				if ext != ".ttf" && ext != ".otf" && ext != ".ttc" {
+-					return nil
+-				}
+-				if seen[p] {
+-					return nil
+-				}
+-				seen[p] = true
+-				cand, ok := classifyFontFile(p)
+-				if ok {
+-					out = append(out, cand)
+-				}
++				addFont(p, false)
+ 				return nil
+ 			})
+ 		}
++		if runtime.GOOS != "darwin" && runtime.GOOS != "windows" {
++			if data, err := exec.Command("fc-list", "--format=%{file}\n").Output(); err == nil {
++				for _, line := range strings.Split(string(data), "\n") {
++					addFont(line, false)
++				}
++			}
++			if data, err := exec.Command("fc-list", ":lang=zh", "--format=%{file}\n").Output(); err == nil {
++				for _, line := range strings.Split(string(data), "\n") {
++					addFont(line, true)
++				}
++			}
++		}
+ 		sort.SliceStable(out, func(i, j int) bool {
+ 			if out[i].score != out[j].score {
+ 				return out[i].score > out[j].score
+@@ -196,9 +215,9 @@
+ 		if strings.Contains(base, "songti") {
+ 			family = FontSerif
+ 		}
+-	case strings.Contains(base, "notosanscjk") || strings.Contains(base, "notosanssc") || strings.Contains(base, "wenquanyi"):
++	case strings.Contains(base, "notosanscjk") || strings.Contains(base, "notosanssc") || strings.Contains(base, "sourcehansans") || strings.Contains(base, "misans") || strings.Contains(base, "wenquanyi"):
+ 		score, cjk = 110, true
+-	case strings.Contains(base, "notoserifcjk"):
++	case strings.Contains(base, "notoserifcjk") || strings.Contains(base, "sourcehanserif"):
+ 		score, cjk, family = 105, true, FontSerif
+ 	case strings.Contains(base, "msyh") || strings.Contains(base, "yahei") || strings.Contains(base, "simhei") || strings.Contains(base, "deng"):
+ 		score, cjk = 110, true
+@@ -223,6 +242,14 @@
+ 	if !bold && !italic {
+ 		score += 4
+ 	}
++	if strings.Contains(base, "regular") {
++		score += 3
++	} else if strings.Contains(base, "normal") {
++		score += 1
++	}
++	if strings.Contains(base, "thin") || strings.Contains(base, "extralight") || strings.Contains(base, "ultralight") || strings.Contains(base, "light") || strings.Contains(base, "hairline") {
++		score -= 20
++	}
+ 	return fontCandidate{path: p, family: family, bold: bold, italic: italic, cjk: cjk, score: score}, true
+ }
+ 
diff --git a/pkgs/by-name/ar/arcmd/package.nix b/pkgs/by-name/ar/arcmd/package.nix
new file mode 100644
index 000000000000..28d3b85b607b
--- /dev/null
+++ b/pkgs/by-name/ar/arcmd/package.nix
@@ -0,0 +1,180 @@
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
+  # Use fontconfig to locate system fonts on NixOS and avoid picking ExtraLight weights.
+  # Upstream report: https://github.com/Ciao1019/ArcMD/issues/508
+  patches = [ ./fontconfig-system-fonts.patch ];
+
+  postPatch = ''
+    substituteInPlace internal/pdf/fonts.go \
+      --replace-fail '"fc-list"' '"${lib.getExe' fontconfig "fc-list"}"'
+  '';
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
+  # Wrap $out/libexec/arcmd instead of renaming $out/bin/arcmd to .arcmd-wrapped,
+  # because mygo passes filepath.Base(os.Executable()) to g_set_prgname (Wayland app_id).
+  dontWrapGApps = true;
+
+  postInstall = ''
+        install -Dm755 "$out/bin/arcmd" "$out/libexec/arcmd"
+        rm "$out/bin/arcmd"
+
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
+  postFixup = ''
+    makeWrapper "$out/libexec/arcmd" "$out/bin/arcmd" \
+      "''${gappsWrapperArgs[@]}"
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
