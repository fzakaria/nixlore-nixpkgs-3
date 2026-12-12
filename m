From: "rczb" <rc-zb@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rime-wanxiang: split variants
Date: Sat, 12 Dec 2026 11:45:08 +0000
Message-ID: <601278.patch.a44d4bef36fa@nixpkgs.nixlore.dev>
In-Reply-To: <601278@nixpkgs.nixlore.dev>
References: <601278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601278/commits/a44d4bef36fa429150ff732225d271bde03fb9c4
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md        |   2 +
 pkgs/by-name/ri/rime-wanxiang/manifest.toml |  49 +++++++
 pkgs/by-name/ri/rime-wanxiang/package.nix   | 151 +++++++++++---------
 pkgs/by-name/ri/rime-wanxiang/update.py     |  69 +++++++++
 4 files changed, 207 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/ri/rime-wanxiang/manifest.toml
 create mode 100755 pkgs/by-name/ri/rime-wanxiang/update.py

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 6089ab7701dc..1ef5131c6815 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -122,6 +122,8 @@
   CLI interface has changed, and coverage files generated before may be rejected.
   See the [upstream changelog](https://github.com/gcovr/gcovr/blob/8.9/CHANGELOG.rst) for details.
 
+- `rime-wanxiang` now packs the `base` (标准版) variant released upstream, instead of a snapshot of the source repository. For other variants, check `rime-wanxiang.variants`.
+
 - `mautrix-whatsapp` has been updated, which now builds with goolm by default, and the `withGoolm` argument was removed.
 
 - The main binary of `git-spice`has been renamed from `gs` to `git-spice`.
diff --git a/pkgs/by-name/ri/rime-wanxiang/manifest.toml b/pkgs/by-name/ri/rime-wanxiang/manifest.toml
new file mode 100644
index 000000000000..618588e65e97
--- /dev/null
+++ b/pkgs/by-name/ri/rime-wanxiang/manifest.toml
@@ -0,0 +1,49 @@
+version = "18.2.4"
+
+[sources.base]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.2.4/rime-wanxiang-base.zip"
+sha256 = "a62c2c580d343c679a0871c841fe7febae2caa612cdebe8efb553afe0dd0058d"
+
+[sources.flypy-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.2.4/rime-wanxiang-flypy-fuzhu.zip"
+sha256 = "63f89bb6e2c0c54c709d722fc1b9ce4f9243bb964d82896992019506fab10818"
+
+[sources.hanxin-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.2.4/rime-wanxiang-hanxin-fuzhu.zip"
+sha256 = "24e956c6cd113e87ef401f50cf0aa3fabafc29e36d62748f42d99850b3c9d290"
+
+[sources.lite]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.2.4/rime-wanxiang-lite.zip"
+sha256 = "9c219d258d173765701413de4e4ab8e500444a145ffd432b6344f3bf74960555"
+
+[sources.moqi-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.2.4/rime-wanxiang-moqi-fuzhu.zip"
+sha256 = "e9f77bb157ca764d0c72ab602c78a18eda3f9da466e2eed5b4e0ff40d9d7f7dc"
+
+[sources.pure]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.2.4/rime-wanxiang-pure.zip"
+sha256 = "f41ed2c16271be7c590af4815b8ce37cf02b85015f8c87cd6011f59aa484bdda"
+
+[sources.shouyou-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.2.4/rime-wanxiang-shouyou-fuzhu.zip"
+sha256 = "6b24790000d6069bfc8e17a5ef60a0cace7dfba815ff7c796f054f69cd496f9f"
+
+[sources.shyplus-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.2.4/rime-wanxiang-shyplus-fuzhu.zip"
+sha256 = "c432d07efbd333aa6b9ede86658e253e95ff1beb0aa103531f969d1ee837e0b3"
+
+[sources.tiger-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.2.4/rime-wanxiang-tiger-fuzhu.zip"
+sha256 = "6a1a7cd48d1eb0152d910a3b430d3829dd36f34cb0859fd457009cbd7c4fcf89"
+
+[sources.wubi-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.2.4/rime-wanxiang-wubi-fuzhu.zip"
+sha256 = "4a6738e7f7a574bf304d3b288cd3eb451b1257f04ea64c155a052c1f88ddfeaa"
+
+[sources.wx-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.2.4/rime-wanxiang-wx-fuzhu.zip"
+sha256 = "82d96eddb620e4e1b41ade005587e1da144d5953c59444c43658de860371b16e"
+
+[sources.zrm-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.2.4/rime-wanxiang-zrm-fuzhu.zip"
+sha256 = "211b3037514a27ff67f280d660c8e37367986fde82263773a4648ef307a6060c"
diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
index b1982c9a4c19..eef73bcf4307 100644
--- a/pkgs/by-name/ri/rime-wanxiang/package.nix
+++ b/pkgs/by-name/ri/rime-wanxiang/package.nix
@@ -1,69 +1,92 @@
 {
   lib,
-  fetchFromGitHub,
+  fetchurl,
   stdenvNoCC,
-  nix-update-script,
+
+  unzip,
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "rime-wanxiang";
-  version = "18.2.4";
-
-  src = fetchFromGitHub {
-    owner = "amzxyz";
-    repo = "rime-wanxiang";
-    tag = "v" + finalAttrs.version;
-    hash = "sha256-HFtGqkCpMKOYXCDWrf3HoOr41GZboewzDsYYGtr4NkI=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    rm -rf README.md .git* custom LICENSE
-
-    mv default.yaml wanxiang_suggested_default.yaml
-
-    mkdir -p $out/share
-    cp -r . $out/share/rime-data
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Feature-rich pinyin schema for Rime";
-    longDescription = ''
-      万象拼音 is a quanpin and shuangpin input schema for Rime based on
-      [万象 dictionaries and grammar models](https://github.com/amzxyz/RIME-LMDG),
-      supporting traditional shuangpin as well as tonal schemata such as 自然龙 and
-      龙码.
-
-      This package is built from the upstream repository snapshots, and includes
-      all the auxiliary encodings.
-
-      The schema requires to work the grammar model `wanxiang-lts-zh-hans.gram`.
-      However, this file is
-      [released](https://github.com/amzxyz/RIME-LMDG/releases/tag/LTS) by
-      carelessly overriding the old versions
-      (see the [discussion](https://github.com/amzxyz/RIME-LMDG/issues/22)). So
-      we can't pack it into Nixpkgs, which demands reproducibility. You have to
-      download it yourself and place it in the user directory of Rime.
-
-      The upstream `default.yaml` is included as
-      `wanxiang_suggested_default.yaml`. To enable it, please modify your
-      `default.custom.yaml` as such:
-
-      ```yaml
-      patch:
-        __include: wanxiang_suggested_default:/
-      ```
-    '';
-    homepage = "https://github.com/amzxyz/rime-wanxiang";
-    downloadPage = "https://github.com/amzxyz/rime-wanxiang/releases";
-    changelog = "https://github.com/amzxyz/rime-wanxiang/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.cc-by-40;
-    maintainers = with lib.maintainers; [ rc-zb ];
-    platforms = lib.platforms.all;
-  };
-})
+let
+
+  manifest = lib.importTOML ./manifest.toml;
+
+  packScheme =
+    variantName: srcSpec:
+    stdenvNoCC.mkDerivation (finalAttrs: {
+      pname = "rime-wanxiang-${variantName}";
+      inherit (manifest) version;
+
+      src = fetchurl srcSpec;
+
+      nativeBuildInputs = [
+        unzip
+      ];
+
+      sourceRoot = ".";
+
+      installPhase = ''
+        runHook preInstall
+
+        rm -rf AGENTS.md README.md custom
+
+        mv default.yaml wanxiang_suggested_default.yaml
+
+        mkdir -p $out/share
+        cp -r . $out/share/rime-data
+
+        runHook postInstall
+      '';
+
+      passthru.variants = variants;
+
+      meta = {
+        description = "Feature-rich pinyin schema for Rime (variant `${variantName}`)";
+        longDescription = ''
+          万象拼音 is a 全拼 and 双拼 input schema for Rime based on
+          [万象 dictionaries and grammar models](https://github.com/amzxyz/RIME-LMDG),
+          supporting traditional shuangpin as well as tonal schemata such as 自然龙 and 龙码.
+
+          This package builds for the `${variantName}` variant of 万象拼音.
+          Access the `variants` attribute for other variants.
+
+          The schema requires to work the grammar model `wanxiang-lts-zh-hans.gram`.
+          However, this file is
+          [released](https://github.com/amzxyz/RIME-LMDG/releases/tag/LTS)
+          by carelessly overriding the old versions (see the
+          [discussion](https://github.com/amzxyz/RIME-LMDG/issues/22)).
+          So we can't pack it into Nixpkgs, which demands reproducibility.
+          You have to download it yourself and place it in the user directory of Rime.
+
+          The upstream `default.yaml` is included as `wanxiang_suggested_default.yaml`.
+          To enable it, please modify your `default.custom.yaml` as such:
+
+          ```yaml
+          patch:
+            __include: wanxiang_suggested_default:/
+          ```
+        '';
+        homepage = "https://github.com/amzxyz/rime-wanxiang";
+        downloadPage = "https://github.com/amzxyz/rime-wanxiang/releases";
+        changelog = "https://github.com/amzxyz/rime-wanxiang/releases/tag/v${finalAttrs.version}";
+        license = lib.licenses.cc-by-40;
+        maintainers = with lib.maintainers; [ rc-zb ];
+        platforms = lib.platforms.all;
+      };
+    });
+
+  variants = builtins.mapAttrs packScheme manifest.sources;
+
+in
+
+variants.base.overrideAttrs (
+  final: prev: {
+    passthru = prev.passthru // {
+      tests = variants;
+      updateScript = {
+        command = ./update.py;
+        attrPath = "rime-wanxiang";
+        supportedFeatures = [ "commit" ];
+      };
+    };
+  }
+)
diff --git a/pkgs/by-name/ri/rime-wanxiang/update.py b/pkgs/by-name/ri/rime-wanxiang/update.py
new file mode 100755
index 000000000000..ae950072fd4b
--- /dev/null
+++ b/pkgs/by-name/ri/rime-wanxiang/update.py
@@ -0,0 +1,69 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p 'python3.withPackages (ps: with ps; [ requests tomli-w ])'
+# ruff: noqa: EXE005
+
+import json
+import os
+import re
+import sys
+import tomllib
+from pathlib import Path
+
+import requests  # ty: ignore[import-not-found]
+import tomli_w  # ty: ignore[import-not-found]
+
+UPSTREAM_URL = "https://api.github.com/repos/amzxyz/rime-wanxiang/releases/latest"
+MANIFEST_FILE = Path("manifest.toml")
+
+os.chdir(Path(__file__).resolve().parent)
+with MANIFEST_FILE.open("rb") as f:
+    old_version = tomllib.load(f)["version"]
+expected_old_version = os.environ.get("UPDATE_NIX_OLD_VERSION")
+if expected_old_version and expected_old_version != old_version:
+    raise ValueError(
+        f"Expected old version {expected_old_version}, found {old_version}"
+    )
+
+with requests.get(
+    UPSTREAM_URL,
+    headers={
+        "Accept": "application/vnd.github+json",
+        "X-GitHub-Api-Version": "2026-03-10",
+    },
+) as r:
+    r.raise_for_status()
+    upstream_manifest = r.json()
+
+version = upstream_manifest["tag_name"].removeprefix("v")
+if not re.match(r"[0-9]", version):
+    raise Exception(f"Bad upstream version: {version}")  # noqa: TRY002
+if version == old_version:
+    print("[]")
+    sys.exit(0)
+
+sources = {}
+for a in upstream_manifest["assets"]:
+    m = re.fullmatch(r"rime-wanxiang-([\w-]+)\.zip", a["name"])
+    if not m:
+        continue
+    sources[m[1]] = {
+        "url": a["browser_download_url"],
+        "sha256": a["digest"].removeprefix("sha256:"),
+    }
+
+
+with MANIFEST_FILE.open("wb") as f:
+    tomli_w.dump({"version": version, "sources": sources}, f)
+
+print(
+    json.dumps(
+        [
+            {
+                "attrPath": os.environ.get("UPDATE_NIX_ATTR_PATH", "rime-wanxiang"),
+                "oldVersion": old_version,
+                "newVersion": version,
+                "files": [str(MANIFEST_FILE.resolve())],
+            }
+        ]
+    )
+)
