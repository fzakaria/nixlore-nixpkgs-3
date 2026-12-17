From: "aviraL27" <aviral.5015.xo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libredb-studio: init at 2.3.0
Date: Thu, 17 Dec 2026 13:43:58 +0000
Message-ID: <603774.patch.b2319e4776d9@nixpkgs.nixlore.dev>
In-Reply-To: <603774@nixpkgs.nixlore.dev>
References: <603774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603774/commits/b2319e4776d94d90f8a33596e68660ad2bdaae9a
X-GitHub-Login: aviraL27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217134358.QfAbXt3KUrQNDJ1oTEld5Miy8CuDr0kuttR96Tt43kQ@z>

---
 pkgs/by-name/li/libredb-studio/package.nix  | 77 +++++++++++++++++++++
 pkgs/by-name/li/libredb-studio/sources.json |  6 ++
 pkgs/by-name/li/libredb-studio/update.py    | 27 ++++++++
 3 files changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/li/libredb-studio/package.nix
 create mode 100644 pkgs/by-name/li/libredb-studio/sources.json
 create mode 100644 pkgs/by-name/li/libredb-studio/update.py

diff --git a/pkgs/by-name/li/libredb-studio/package.nix b/pkgs/by-name/li/libredb-studio/package.nix
new file mode 100644
index 000000000000..ee65fc03ea1c
--- /dev/null
+++ b/pkgs/by-name/li/libredb-studio/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchurl,
+  makeWrapper,
+  nodejs_24,
+  python3,
+}:
+
+let
+  sources = lib.importJSON ./sources.json;
+  inherit (sources) version;
+  arch =
+    {
+      x86_64-linux = "x64";
+      aarch64-linux = "arm64";
+    }
+    .${stdenv.hostPlatform.system};
+  launcher = fetchurl {
+    url = "https://raw.githubusercontent.com/libredb/libredb-studio/${version}/packaging/linux/libredb-studio";
+    hash = sources.launcher;
+  };
+in
+stdenvNoCC.mkDerivation {
+  pname = "libredb-studio";
+  inherit version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/libredb/libredb-studio/releases/download/${version}/libredb-studio-standalone-${version}-linux-${arch}.tar.gz";
+    hash = sources.${arch};
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  dontBuild = true;
+  # Studio verifies the digest of each bundled provider at startup.
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/lib/libredb-studio" "$out/bin"
+    cp -a . "$out/lib/libredb-studio/"
+    substitute ${launcher} "$out/lib/libredb-studio/launch" \
+      --replace-fail '#!/bin/sh' '#!${stdenv.shell}' \
+      --replace-fail '/usr/lib/libredb-studio' "$out/lib/libredb-studio" \
+      --replace-fail '"$LIBREDB_STUDIO_HOME/node/bin/node"' '"${lib.getExe nodejs_24}"'
+    chmod +x "$out/lib/libredb-studio/launch"
+    makeWrapper "$out/lib/libredb-studio/launch" "$out/bin/libredb-studio" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc.lib ]}"
+    runHook postInstall
+  '';
+
+  passthru.updateScript = [
+    (lib.getExe python3)
+    ./update.py
+  ];
+
+  meta = {
+    description = "Web-based database IDE";
+    homepage = "https://libredb.org";
+    changelog = "https://github.com/libredb/libredb-studio/releases/tag/${version}";
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      aviraL27
+      cevheri
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "libredb-studio";
+  };
+}
diff --git a/pkgs/by-name/li/libredb-studio/sources.json b/pkgs/by-name/li/libredb-studio/sources.json
new file mode 100644
index 000000000000..98250df6a6ea
--- /dev/null
+++ b/pkgs/by-name/li/libredb-studio/sources.json
@@ -0,0 +1,6 @@
+{
+  "version": "2.3.0",
+  "launcher": "sha256-fGJx72/FYkY6RrFKkSUUX0+o02a4TAtx8LefzgDsKXM=",
+  "x64": "sha256-h7t22ctmuy6ofMx89UJ9PQgxFSBVYpJpGUJPb70llxk=",
+  "arm64": "sha256-4QjmkRAR+JqMoNS8SAfu1tQx0rqiT2RgeLVqLlOzd7Q="
+}
diff --git a/pkgs/by-name/li/libredb-studio/update.py b/pkgs/by-name/li/libredb-studio/update.py
new file mode 100644
index 000000000000..365d4de7e83e
--- /dev/null
+++ b/pkgs/by-name/li/libredb-studio/update.py
@@ -0,0 +1,27 @@
+import base64
+import hashlib
+import json
+from pathlib import Path
+from urllib.request import urlopen
+
+
+def sri(digest):
+    return "sha256-" + base64.b64encode(digest).decode()
+
+
+with urlopen("https://api.github.com/repos/libredb/libredb-studio/releases/latest") as response:
+    release = json.load(response)
+
+version = release["tag_name"]
+with urlopen(f"https://raw.githubusercontent.com/libredb/libredb-studio/{version}/packaging/linux/libredb-studio") as response:
+    sources = {"version": version, "launcher": sri(hashlib.file_digest(response, "sha256").digest())}
+
+assets = {asset["name"]: asset for asset in release["assets"]}
+for arch in ("x64", "arm64"):
+    asset = assets[f"libredb-studio-standalone-{version}-linux-{arch}.tar.gz"]
+    algorithm, digest = asset["digest"].split(":")
+    if algorithm != "sha256":
+        raise ValueError(f"Unexpected release digest: {asset['digest']}")
+    sources[arch] = sri(bytes.fromhex(digest))
+
+Path("pkgs/by-name/li/libredb-studio/sources.json").write_text(json.dumps(sources, indent=2) + "\n")
