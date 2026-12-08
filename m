From: "Bryan Bakonyi" <rezadoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tagstudio: init at 9.6.4
Date: Tue, 08 Dec 2026 21:17:12 +0000
Message-ID: <599571.patch.2130cd568afd@nixpkgs.nixlore.dev>
In-Reply-To: <599571@nixpkgs.nixlore.dev>
References: <599571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599571/commits/2130cd568afd5729fae78813149957d51807cc06
X-GitHub-Login: rezadoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (Claude Opus 5.5)
---
 pkgs/by-name/ta/tagstudio/package.nix | 168 ++++++++++++++++++++++++++
 1 file changed, 168 insertions(+)
 create mode 100644 pkgs/by-name/ta/tagstudio/package.nix

diff --git a/pkgs/by-name/ta/tagstudio/package.nix b/pkgs/by-name/ta/tagstudio/package.nix
new file mode 100644
index 000000000000..84aa209ff546
--- /dev/null
+++ b/pkgs/by-name/ta/tagstudio/package.nix
@@ -0,0 +1,168 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3Packages,
+  qt6,
+  wrapGAppsHook3,
+  writableTmpDirAsHomeHook,
+  ffmpeg-headless,
+  pipewire,
+  ripgrep,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "tagstudio";
+  version = "9.6.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "TagStudioDev";
+    repo = "TagStudio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LwnyxT3EJiBYxK+Tc+43WWFu5TxwcY7UIcGIDvdGsM0=";
+  };
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    # Qt file dialogs still go through GTK/GIO on some desktops.
+    # https://github.com/NixOS/nixpkgs/issues/149812
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtmultimedia
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ];
+
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies = with python3Packages; [
+    audioop-lts
+    chardet_5
+    ffmpeg-python
+    humanfriendly
+    mutagen
+    numpy
+    opencv-python
+    pillow
+    pillow-heif
+    pillow-jxl-plugin
+    py7zr
+    pydantic
+    pydub
+    pygments
+    pyside6
+    rarfile
+    rawpy
+    requests
+    semver
+    send2trash
+    sqlalchemy
+    srctools
+    structlog
+    toml
+    typing-extensions
+    ujson
+    wcmatch
+  ];
+
+  # Upstream pins exact/compatible versions for its PyInstaller builds.
+  # Pillow 13 / pillow-heif 1.8: upstream bumped these pins after 9.6.4
+  # (873de7e) without any code changes.
+  pythonRelaxDeps = [
+    "numpy"
+    "pillow"
+    "pillow-heif"
+    "py7zr"
+    "pyside6"
+    "rarfile"
+    "rawpy"
+    "requests"
+    "semver"
+    "structlog"
+    "typing-extensions"
+  ];
+
+  postInstall = ''
+    install -Dm644 src/tagstudio/resources/tagstudio.desktop -t $out/share/applications
+    install -Dm644 src/tagstudio/resources/icon.png $out/share/icons/hicolor/512x512/apps/tagstudio.png
+  '';
+
+  # Wrap once, with both the GApps and Qt environments.
+  dontWrapGApps = true;
+  dontWrapQtApps = true;
+  makeWrapperArgs = [
+    # ffmpeg/ffprobe: audio & video previews; rg: fast library refresh.
+    # Suffixed so a user's own builds on PATH take precedence.
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      ffmpeg-headless
+      ripgrep
+    ])
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "--suffix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [ pipewire ])
+  ];
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  nativeCheckInputs = with python3Packages; [
+    pytest-mock
+    pytest-qt
+    pytest-xdist
+    pytestCheckHook
+    syrupy
+    writableTmpDirAsHomeHook
+  ];
+
+  preCheck = ''
+    export QT_QPA_PLATFORM=offscreen
+  '';
+
+  # These need a writable library fixture or network access
+  # (list taken from upstream's own nix/package/default.nix).
+  disabledTests = [
+    "test_badge_visual_state"
+    "test_browsing_state_update"
+    "test_close_library"
+    "test_flow_layout_happy_path"
+    "test_get"
+    "test_github_api_unavailable"
+    "test_json_migration"
+    "test_library_migrations"
+    "test_update_tags"
+    # Snapshot was written by syrupy 5 (one-line repr); syrupy 6 serializes
+    # dataclasses field-by-field, so the identical value no longer matches.
+    "test_generate_preview_data"
+  ];
+  disabledTestPaths = [
+    "tests/qt/test_field_containers.py"
+    "tests/qt/test_file_path_options.py"
+    "tests/qt/test_tag_search_panel.py"
+  ];
+
+  pythonImportsCheck = [ "tagstudio" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "User-focused photo and file management system built around tags";
+    homepage = "https://docs.tagstud.io/";
+    changelog = "https://github.com/TagStudioDev/TagStudio/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ rezadoz ];
+    mainProgram = "tagstudio";
+    platforms = lib.platforms.linux;
+  };
+})
