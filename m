From: "rczb" <rc-zb@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rime-wanxiang: split variants, -> 18.4.3
Date: Sat, 12 Dec 2026 11:45:08 +0000
Message-ID: <601278.patch.85cf5316aa35@nixpkgs.nixlore.dev>
In-Reply-To: <601278@nixpkgs.nixlore.dev>
References: <601278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601278/commits/85cf5316aa35d7a9dea4c981c20f3837bc44c439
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
index 000000000000..c25141c764a8
--- /dev/null
+++ b/pkgs/by-name/ri/rime-wanxiang/manifest.toml
@@ -0,0 +1,49 @@
+version = "18.4.3"
+
+[sources.base]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.4.3/rime-wanxiang-base.zip"
+sha256 = "c9c599ea24ae3e1711784d0e11ea77f1d8d541bde147e868e29909a635135439"
+
+[sources.flypy-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.4.3/rime-wanxiang-flypy-fuzhu.zip"
+sha256 = "b8ac24f2bc6d4ca57986e432490de72d6444e45b1aa6ea8bea61e310d6eb4be1"
+
+[sources.hanxin-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.4.3/rime-wanxiang-hanxin-fuzhu.zip"
+sha256 = "985b83c7f69f091a7d33a793d6b00ee705c05ed3c5467f2132d72303014fda61"
+
+[sources.lite]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.4.3/rime-wanxiang-lite.zip"
+sha256 = "b4312108977121a785bac9f8407450ccc54b2cdaf61df210dcdddd53a318dff2"
+
+[sources.moqi-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.4.3/rime-wanxiang-moqi-fuzhu.zip"
+sha256 = "87bb85c71d856a601878c79f76f9423efc49bd4b4bfa62d4947ef9d923f55c4d"
+
+[sources.pure]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.4.3/rime-wanxiang-pure.zip"
+sha256 = "3d02b514bf07d6ed3a67b12d9e8d338f712d00155a94fc86271756897e67241e"
+
+[sources.shouyou-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.4.3/rime-wanxiang-shouyou-fuzhu.zip"
+sha256 = "aa2590e7b0a63990d1b96d8648b9cf9b092ac0ab403eda4cf3905dde33906fb6"
+
+[sources.shyplus-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.4.3/rime-wanxiang-shyplus-fuzhu.zip"
+sha256 = "529026a4fa87f2da084c10e7e2f4a437a126842e2f2f19be65f218a7dd78a87e"
+
+[sources.tiger-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.4.3/rime-wanxiang-tiger-fuzhu.zip"
+sha256 = "0626b451fd112ea627b25bbe79a24eef245e0b5c4564effe74d06f5ea424326c"
+
+[sources.wubi-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.4.3/rime-wanxiang-wubi-fuzhu.zip"
+sha256 = "9f749055aa307dc62eb6e24709d536fd7612a02531aa0c74009337082374e2be"
+
+[sources.wx-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.4.3/rime-wanxiang-wx-fuzhu.zip"
+sha256 = "6e3060e5c459720e16db9fa6844b0daa09383f8ec0d2df966fd8886bf61b5f8b"
+
+[sources.zrm-fuzhu]
+url = "https://github.com/amzxyz/rime-wanxiang/releases/download/v18.4.3/rime-wanxiang-zrm-fuzhu.zip"
+sha256 = "1944b1181fe97b38840ad3f515b6557045a4bafbe5423ad5232a6052726230fe"
diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
index 1acefa26b574..eef73bcf4307 100644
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
-  version = "18.4.1";
-
-  src = fetchFromGitHub {
-    owner = "amzxyz";
-    repo = "rime-wanxiang";
-    tag = "v" + finalAttrs.version;
-    hash = "sha256-5tkRvkAgElKTBv4RXB88FaNUxBRY9L3Y1FLBa1g6QiE=";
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
