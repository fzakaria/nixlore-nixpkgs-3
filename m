From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-face-tracker: init at 0.9.1
Date: Fri, 18 Dec 2026 10:52:08 +0000
Message-ID: <604149.patch.fdeaa93156eb@nixpkgs.nixlore.dev>
In-Reply-To: <604149@nixpkgs.nixlore.dev>
References: <604149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604149/commits/fdeaa93156ebab0ea4150287d0d0ad6fdce62461
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/obs-face-tracker/models.nix       |  67 +++++++++++
 .../plugins/obs-face-tracker/package.nix      | 107 ++++++++++++++++++
 .../plugins/obs-face-tracker/update.sh        |  54 +++++++++
 3 files changed, 228 insertions(+)
 create mode 100644 pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-face-tracker/models.nix
 create mode 100644 pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-face-tracker/package.nix
 create mode 100755 pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-face-tracker/update.sh

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-face-tracker/models.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-face-tracker/models.nix
new file mode 100644
index 000000000000..ecdfaa7fd7bc
--- /dev/null
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-face-tracker/models.nix
@@ -0,0 +1,67 @@
+# Data files fetched by upstream's ci/download-dlib-models.sh, kept in sync by ./update.sh.
+# Each model records its license and where it goes in the plugin's data directory.
+{
+  lib,
+  fetchurl,
+}:
+
+let
+  # Upstream clones dlib-models at HEAD; ./update.sh pins its latest commit
+  dlibModelsRev = "fd81b6308a6a73d4ce08859eb2f4b628a21e27a2";
+
+  fromDlibModels =
+    name: args:
+    fetchurl (
+      {
+        url = "https://raw.githubusercontent.com/davisking/dlib-models/${dlibModelsRev}/${name}";
+      }
+      // args
+    );
+in
+{
+  models = {
+    frontal_face_detector = fetchurl {
+      url = "https://github.com/norihiro/obs-face-tracker/releases/download/0.7.0-hogdata/frontal_face_detector.dat.bz2";
+      hash = "sha256-fvAxW4qJOAioyMFnfH9JtRlTjtG0IF1tJAoCdO/9KXU=";
+      passthru.installPath = "dlib_hog_model/frontal_face_detector.dat";
+      meta.license = lib.licenses.boost;
+    };
+
+    mmod_human_face_detector = fromDlibModels "mmod_human_face_detector.dat.bz2" {
+      hash = "sha256-256eQPCSwRjV6z5kOTWyFoOBcHk1WVFVQcVqK1DZ/IQ=";
+      passthru.installPath = "dlib_cnn_model/mmod_human_face_detector.dat";
+      meta.license = lib.licenses.cc0;
+    };
+
+    shape_predictor_5_face_landmarks = fromDlibModels "shape_predictor_5_face_landmarks.dat.bz2" {
+      hash = "sha256-bnh7vr9cnv23k/bNHwIyMMRBMwZgXyTymfEoaflapHI=";
+      passthru.installPath = "dlib_face_landmark_model/shape_predictor_5_face_landmarks.dat";
+      meta.license = lib.licenses.cc0;
+    };
+
+    # Trained on the iBUG 300-W dataset, whose license excludes commercial use
+    shape_predictor_68_face_landmarks = fromDlibModels "shape_predictor_68_face_landmarks.dat.bz2" {
+      hash = "sha256-fWY3uPNN2wwTY+CaRiiss0MUAZ7DVm/Wa4DATdppgPU=";
+      passthru.installPath = "dlib_face_landmark_model/shape_predictor_68_face_landmarks.dat";
+      meta.license = lib.licenses.unfree;
+    };
+
+    shape_predictor_68_face_landmarks_GTX =
+      fromDlibModels "shape_predictor_68_face_landmarks_GTX.dat.bz2"
+        {
+          hash = "sha256-++a0i8GWqrQWQWfGDuHgtU9SfoCGW+/1d4s8dGS8xjk=";
+          passthru.installPath = "dlib_face_landmark_model/shape_predictor_68_face_landmarks_GTX.dat";
+          meta.license = lib.licenses.unfree;
+        };
+  };
+
+  # Installed next to the models, as upstream does
+  license = fromDlibModels "LICENSE" {
+    hash = "sha256-ah7lQ+UoLNkGGIHt9GLm/asYHzKNpx/CyaaVCoDpTQE=";
+  };
+
+  # The 68-point models' license terms are cut from this
+  readme = fromDlibModels "README.md" {
+    hash = "sha256-nG0Yoqg87rwTaZeUHskTzMBUiIniREA4G9BtdFOwXjw=";
+  };
+}
diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-face-tracker/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-face-tracker/package.nix
new file mode 100644
index 000000000000..8c847a528ff9
--- /dev/null
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-face-tracker/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitHub,
+  cmake,
+  dlib,
+  obs-studio,
+  qt6,
+  # Also install the 68-point landmark models, which are trained on a dataset
+  # that excludes commercial use (upstream's `--nonfree` data)
+  withNonfreeModels ? false,
+}:
+
+let
+  dlibModels = callPackage ./models.nix { };
+
+  installedModels =
+    with dlibModels.models;
+    [
+      frontal_face_detector
+      mmod_human_face_detector
+      shape_predictor_5_face_landmarks
+    ]
+    ++ lib.optionals withNonfreeModels [
+      shape_predictor_68_face_landmarks
+      shape_predictor_68_face_landmarks_GTX
+    ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-face-tracker";
+  version = "0.9.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "norihiro";
+    repo = "obs-face-tracker";
+    tag = finalAttrs.version;
+    # For libvisca-ip, a fork of libvisca with VISCA over TCP and UDP
+    fetchSubmodules = true;
+    hash = "sha256-mlbzuXcXyw3DVPKl0sZZfLNXj9plF4pYQg+DGzKqTxw=";
+  };
+
+  postPatch = ''
+    # dlib comes from nixpkgs; drop the vendored fork so its headers stay off the include path
+    rm -r dlib
+
+    # The dock uses Qt private headers, which need an explicit find_package since Qt 6.10
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'COMPONENTS Widgets Core Gui)' 'COMPONENTS Widgets Core Gui COMPONENTS_LINUX GuiPrivate)'
+
+    # Mirrors upstream's ci/download-dlib-models.sh; CMake installs everything in data/
+  ''
+  + lib.concatMapStrings (model: ''
+    mkdir -p data/${dirOf model.installPath}
+    bunzip2 < ${model} > data/${model.installPath}
+  '') installedModels
+  + ''
+    cp ${dlib.src}/LICENSE.txt data/LICENSE-dlib
+    cp ${dlibModels.license} data/LICENSE-dlib-models
+  ''
+  + lib.optionalString withNonfreeModels ''
+    awk '/^##/{p=0} /^##.*shape_predictor_68/{p=1} p' ${dlibModels.readme} > data/LICENSE-shape_predictor_68_face_landmarks
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    dlib
+    obs-studio
+    qt6.qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    (lib.cmakeFeature "QT_VERSION" "6")
+    # Use dlib from nixpkgs; upstream's fork only trims optional dependencies
+    (lib.cmakeBool "WITH_DLIB_SUBMODULE" false)
+    # Defaults to ON, which installs to a portable obs-plugins/64bit layout
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  passthru = {
+    inherit dlibModels;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Plugin for OBS Studio to track faces and crop or pan to them";
+    homepage = "https://github.com/norihiro/obs-face-tracker";
+    changelog = "https://github.com/norihiro/obs-face-tracker/releases/tag/${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ mistyttm ];
+    license = lib.unique (
+      with lib.licenses;
+      [
+        gpl2Only
+        # Vendored libvisca-ip
+        lgpl21Plus
+      ]
+      ++ map (model: model.meta.license) installedModels
+    );
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-face-tracker/update.sh b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-face-tracker/update.sh
new file mode 100755
index 000000000000..1ae2fdf7de04
--- /dev/null
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-face-tracker/update.sh
@@ -0,0 +1,54 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix nix-update
+# shellcheck shell=bash
+
+# Updates the plugin, then re-pins the model files that upstream's
+# ci/download-dlib-models.sh fetches, rewriting them in models.nix.
+
+set -euo pipefail
+
+attr="${UPDATE_NIX_ATTR_PATH:-obs-studio-plugins.obs-face-tracker}"
+dir="$(dirname "$(readlink -f "$0")")"
+models="$dir/models.nix"
+
+prefetch() {
+  nix-hash --type sha256 --to-sri "$(nix-prefetch-url --type sha256 "$@" 2>/dev/null)"
+}
+
+nix-update "$attr"
+
+version="$(nix-instantiate --eval --raw -A "$attr.version")"
+
+script="$(curl -fsSL "https://raw.githubusercontent.com/norihiro/obs-face-tracker/$version/ci/download-dlib-models.sh")"
+
+# The HOG model is a release asset; upstream's script names the release it comes from
+hogUrl="$(grep -oE 'https://github.com/norihiro/obs-face-tracker/releases/download/[^ ]+/frontal_face_detector\.dat\.bz2' <<<"$script")"
+
+# URL and hash of every file in models.nix, one per line
+sources() {
+  nix-instantiate --eval --strict --json -E "
+    let d = (import ./. { }).$attr.dlibModels; in
+    map (s: { url = builtins.head s.urls; hash = s.outputHash; })
+      (builtins.attrValues d.models ++ [ d.license d.readme ])
+  " | jq -r '.[] | "\(.url) \(.hash)"'
+}
+
+# Fail if upstream starts using a dlib-models file that models.nix doesn't fetch yet
+known="$(sources | awk '{ print $1 }' | xargs -n1 basename)"
+grep -oE 'dlib-models/[A-Za-z0-9_.-]+' <<<"$script" | sed 's|^dlib-models/||' | sort -u | while read -r f; do
+  if ! grep -qxF "$f" <<<"$known"; then
+    echo "error: upstream now uses dlib-models/$f; add it to models.nix and package.nix" >&2
+    exit 1
+  fi
+done
+
+# Upstream clones dlib-models at HEAD, so track its latest commit
+rev="$(curl -fsSL https://api.github.com/repos/davisking/dlib-models/commits/master | jq -r .sha)"
+oldRev="$(grep -oP 'dlibModelsRev = "\K[0-9a-f]+' "$models")"
+oldHogUrl="$(sources | awk '/frontal_face_detector/ { print $1 }')"
+sed -i -e "s|$oldRev|$rev|" -e "s|$oldHogUrl|$hogUrl|" "$models"
+
+# The URLs now point at the new files; replace each old hash with the new one
+sources | while read -r url hash; do
+  sed -i "s|\"$hash\"|\"$(prefetch "$url")\"|" "$models"
+done
