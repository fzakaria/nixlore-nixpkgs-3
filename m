From: "Ironship" <25068602+Ironship@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] wordhunter: init at 1.0.6
Date: Sat, 18 Jul 2026 15:01:49 +0000
Message-ID: <543250.patch.49d1f1dd89db@nixpkgs.nixlore.dev>
In-Reply-To: <543250@nixpkgs.nixlore.dev>
References: <543250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543250/commits/49d1f1dd89db51c680f141d3b25ac6db42452e02
X-GitHub-Login: Ironship
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260718150149.qomRNHAbmDXnwdJmuSr7H5c2wBr_hq8wy0z3tfNw6mg@z>

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/wo/wordhunter/package.nix | 85 ++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/wo/wordhunter/package.nix

diff --git a/pkgs/by-name/wo/wordhunter/package.nix b/pkgs/by-name/wo/wordhunter/package.nix
new file mode 100644
index 000000000000..ce773c9773d7
--- /dev/null
+++ b/pkgs/by-name/wo/wordhunter/package.nix
@@ -0,0 +1,85 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+  syncthing,
+}:
+
+let
+  pname = "wordhunter";
+  version = "1.0.6";
+
+  src = fetchurl {
+    url = "https://github.com/Ironship/WordHunter/releases/download/WordHunter${version}/WordHunter-${version}-x86_64.AppImage";
+    hash = "sha256-ARlLOghVz9THbmeXe0vS60qiM8OTy9rxe3qam9AJ2z8=";
+  };
+
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+
+    postExtract = ''
+      rm "$out/usr/bin/syncthing"
+      test ! -e "$out/usr/bin/syncthing"
+    '';
+  };
+
+  syncthingExecutable = lib.getExe syncthing;
+  wrapperProfile = ''
+    export WORDHUNTER_SYNCTHING="${syncthingExecutable}"
+  '';
+in
+(appimageTools.wrapAppImage {
+  inherit pname version;
+
+  src = appimageContents;
+
+  extraPkgs = _pkgs: [ syncthing ];
+
+  profile = wrapperProfile;
+
+  extraInstallCommands = ''
+    install -m 444 -D \
+      "${appimageContents}/usr/share/applications/Word Hunter.desktop" \
+      "$out/share/applications/com.wordhunter.app.desktop"
+    substituteInPlace "$out/share/applications/com.wordhunter.app.desktop" \
+      --replace-fail 'Exec=word-hunter-rustified' 'Exec=wordhunter'
+
+    cp -r "${appimageContents}/usr/share/icons" "$out/share/"
+
+    install -m 444 -D \
+      "${appimageContents}/usr/share/metainfo/com.wordhunter.app.metainfo.xml" \
+      "$out/share/metainfo/com.wordhunter.app.metainfo.xml"
+    substituteInPlace "$out/share/metainfo/com.wordhunter.app.metainfo.xml" \
+      --replace-fail \
+        '<launchable type="desktop-id">Word Hunter.desktop</launchable>' \
+        '<launchable type="desktop-id">com.wordhunter.app.desktop</launchable>' \
+      --replace-fail \
+        '<binary>word-hunter-rustified</binary>' \
+        '<binary>wordhunter</binary>'
+  '';
+
+  passthru = {
+    inherit
+      appimageContents
+      src
+      syncthingExecutable
+      wrapperProfile
+      ;
+    systemSyncthing = syncthing;
+  };
+
+  meta = {
+    description = "Local-first reader and vocabulary trainer";
+    homepage = "https://ironship.github.io/WordHunter-site/";
+    downloadPage = "https://github.com/Ironship/WordHunter/releases";
+    changelog = "https://github.com/Ironship/WordHunter/releases/tag/WordHunter${version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ ironship ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    mainProgram = "wordhunter";
+    platforms = [ "x86_64-linux" ];
+  };
+}).overrideAttrs
+  (_: {
+    strictDeps = true;
+  })
