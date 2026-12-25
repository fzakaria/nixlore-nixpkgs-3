From: "Henri" <mailhenrimal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openexpress: init at 0.20.2
Date: Fri, 25 Dec 2026 04:01:01 +0000
Message-ID: <607123.patch.446a544317e4@nixpkgs.nixlore.dev>
In-Reply-To: <607123@nixpkgs.nixlore.dev>
References: <607123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607123/commits/446a544317e479a6d7d81ec2efe4023bb9009d91
X-GitHub-Login: integeresting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openexpress/package.nix | 116 ++++++++++++++++++++++++
 1 file changed, 116 insertions(+)
 create mode 100644 pkgs/by-name/op/openexpress/package.nix

diff --git a/pkgs/by-name/op/openexpress/package.nix b/pkgs/by-name/op/openexpress/package.nix
new file mode 100644
index 000000000000..3093336ab6e2
--- /dev/null
+++ b/pkgs/by-name/op/openexpress/package.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  gettext,
+  gtk4,
+  libadwaita,
+  libshumate,
+  protobufc,
+  glib,
+  gobject-introspection,
+  wrapGAppsHook4,
+  appstream,
+  fontconfig,
+  tzdata,
+  makeFontsConf,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "openexpress";
+  version = "0.20.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "TomaszBojanowski";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "h/Aypc9MQXaSm1Ln/73Koi2KsVWBjP5i9kdNI1NTn2s=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    libshumate
+    protobufc
+    glib
+  ];
+
+  nativeBuildInputs = [
+    appstream
+    gettext
+    gobject-introspection
+    wrapGAppsHook4
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    fontconfig
+    tzdata
+  ];
+
+  dependencies = with python3Packages; [
+    requests
+    idna
+    urllib3
+    certifi
+    charset-normalizer
+    mutagen
+    pygobject3
+  ];
+
+  # see packaging/flatpak/io.github.tomaszbojanowski.OpenExpress.yml
+  postInstall = ''
+    APPURI="io.github.tomaszbojanowski.OpenExpress"
+    mkdir -p $out/share/applications
+
+    # compile metainfo with translations
+    python -m openexpress.catalogs
+
+    python -c "from openexpress.desktop import desktop_entry; \
+      print(desktop_entry('openexpress gui'), end=''')" \
+      > "$out/share/applications/$APPURI.desktop"
+
+    install -Dm644 "openexpress/data/$APPURI.svg" \
+      "$out/share/icons/hicolor/scalable/apps/$APPURI.svg"
+
+    install -Dm644 "openexpress/data/$APPURI-symbolic.svg" \
+      "$out/share/icons/hicolor/symbolic/apps/$APPURI-symbolic.svg"
+
+    for icon in openexpress/data/$APPURI-*-symbolic.svg; do
+      install -Dm644 "$icon" \
+        "$out/share/icons/hicolor/symbolic/apps/$(basename "$icon")"
+    done
+
+    install -Dm644 "openexpress/data/$APPURI.metainfo.xml" \
+      "$out/share/metainfo/$APPURI.metainfo.xml"
+  '';
+
+  disabledTests = [
+    # overwrites Pythonpath
+    "test_the_record_of_the_last_sync_is_read_as_utf_8_whatever_the_locale"
+    # depends on system specific performance
+    "test_long_text_without_spaces_is_redacted_quickly"
+  ];
+
+  preCheck = ''
+    export FONTCONFIG_FILE=${makeFontsConf { fontDirectories = [ ]; }}
+    export TZDIR="${tzdata}/share/zoneinfo"
+  '';
+
+  meta = {
+    description = "Unofficial Garmin device manager";
+    homepage = "https://openexpress.bojanowski.me";
+    license = lib.licenses.gpl3Plus;
+    longDescription = ''
+      An unofficial Linux app for Garmin watches and bike computers:
+      sync with Garmin Connect, software updates, maps,
+      Connect IQ apps and music over USB.
+    '';
+    platforms = lib.platforms.linux;
+    mainProgram = "openexpress";
+    maintainers = with lib.maintainers; [ Integeresting ];
+  };
+}
