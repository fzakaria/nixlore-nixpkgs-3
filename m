From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] cq-editor: init at 0.7.0
Date: Sun, 01 Feb 2026 22:45:39 +0000
Message-ID: <486070.patch.2365fb78d3ee@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070/commits/2365fb78d3ee6eae4aa96b28006bfadd0da6d7a6
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cq/cq-editor/package.nix | 77 +++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/cq/cq-editor/package.nix

diff --git a/pkgs/by-name/cq/cq-editor/package.nix b/pkgs/by-name/cq/cq-editor/package.nix
new file mode 100644
index 000000000000..e0b00aae1897
--- /dev/null
+++ b/pkgs/by-name/cq/cq-editor/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  fetchFromGitHub,
+  libsForQt5,
+  makeDesktopItem,
+  nix-update-script,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "cq-editor";
+  version = "0.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CadQuery";
+    repo = "cq-editor";
+    rev = finalAttrs.version;
+    hash = "sha256-zE4vlrEy6/3nMptuQWmy8t0xuxFCqJJvJF39ZmHj4ik=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  nativeBuildInputs = [ libsForQt5.wrapQtAppsHook ];
+
+  dependencies = [
+    python3Packages.cadquery
+    python3Packages.logbook
+    python3Packages.path
+    python3Packages.pyqt5
+    python3Packages.pyqtgraph
+    python3Packages.qtawesome
+    python3Packages.qtconsole
+    python3Packages.requests
+  ];
+
+  pythonRelaxDeps = [
+    "qtawesome"
+    "qtconsole"
+  ];
+
+  # cq-editor crashes when trying to use Wayland, so force xcb:
+  # https://github.com/CadQuery/CQ-editor/issues/266
+  qtWrapperArgs = [
+    "--set"
+    "QT_QPA_PLATFORM"
+    "xcb"
+  ];
+
+  postFixup = ''
+    wrapQtApp "$out/bin/cq-editor"
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "com.cadquery.CadQuery";
+      desktopName = "CadQuery";
+      icon = "cadquery";
+      exec = "cq-editor %f";
+      categories = [
+        "Graphics"
+        "3DGraphics"
+        "Engineering"
+      ];
+      type = "Application";
+      comment = "CadQuery GUI editor based on PyQT";
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CadQuery GUI editor based on PyQT";
+    homepage = "https://github.com/CadQuery/CQ-editor";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cjshearer ];
+  };
+})
