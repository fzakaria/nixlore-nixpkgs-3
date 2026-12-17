From: "Cole Gerdemann" <cole@coleg.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-cursor: 3.27.22 -> 3.35.4
Date: Thu, 17 Dec 2026 05:56:56 +0000
Message-ID: <603519.patch.fc2797372a70@nixpkgs.nixlore.dev>
In-Reply-To: <603519@nixpkgs.nixlore.dev>
References: <603519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603519/commits/fc2797372a7028ad01b7976eaa5a1bcd5f9e9b8f
X-GitHub-Login: CorvetteCole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cursor >= 3.30 moved its bundled ripgrep from
@vscode/ripgrep/bin/rg to @cursor/ripgrep-<platform>/bin/rg, which made
buildVscode's postPatch fail. Add a placeholder at the old path so that
step succeeds, then replace the real binary at the new path with
nixpkgs' ripgrep on Linux (and mark it executable on Darwin), matching
the previous behaviour.

The macOS DMG now contains "Grok Build.app" instead of "Cursor.app",
so update sourceRoot accordingly.

Resolves #600405
---
 pkgs/by-name/co/code-cursor/package.nix  | 93 ++++++++++++++++++------
 pkgs/by-name/co/code-cursor/sources.json | 16 ++--
 2 files changed, 80 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index fca3fe71ab02..9f348a1f2edd 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -5,6 +5,7 @@
   fetchurl,
   appimageTools,
   undmg,
+  ripgrep,
   commandLineArgs ? "",
   useVSCodeRipgrep ? stdenv.hostPlatform.isDarwin,
 }:
@@ -25,7 +26,8 @@ in
 (buildVscode rec {
   inherit commandLineArgs useVSCodeRipgrep;
   inherit (sourcesJson) version;
-  # Cursor reports vscode >= 1.122 but still ships @vscode/ripgrep.
+  # Cursor reports vscode >= 1.122 but, until 3.29, still shipped @vscode/ripgrep.
+  # Since 3.30 the rg binary lives in @cursor/ripgrep-<platform> (see prePatch below).
   # Capping the build-time vscodeVersion avoids modifying the notarized app bundle on Darwin.
   vscodeVersion =
     if lib.versionAtLeast sourcesJson.vscodeVersion "1.122.0" then
@@ -54,7 +56,10 @@ in
   extraNativeBuildInputs = lib.optionals hostPlatform.isDarwin [ undmg ];
 
   sourceRoot =
-    if hostPlatform.isLinux then "${pname}-${version}-extracted/usr/share/cursor" else "Cursor.app";
+    if hostPlatform.isLinux then
+      "${pname}-${version}-extracted/usr/share/cursor"
+    else
+      "Grok Build.app"; # renamed from "Cursor.app" in recent releases
 
   tests = { };
 
@@ -88,23 +93,69 @@ in
     mainDarwinApp = "Cursor.app";
   };
 }).overrideAttrs
-  (oldAttrs: {
-    autoPatchelfIgnoreMissingDeps =
-      (oldAttrs.autoPatchelfIgnoreMissingDeps or [ ])
-      ++ lib.optionals (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMusl) [
-        "libc.musl-*.so.*" # musl-based node modules are not used on glibc systems
-      ];
-
-    preFixup =
-      (oldAttrs.preFixup or "")
-      + lib.optionalString hostPlatform.isLinux ''
-        sed -i '/^Keywords=/a MimeType=application/x-cursor-workspace;' \
-          $out/share/applications/cursor.desktop
+  (
+    oldAttrs:
+    let
+      # Cursor >= 3.30 moved its bundled ripgrep from
+      # @vscode/ripgrep/bin/rg to @cursor/ripgrep-<platform>/bin/rg, and
+      # @vscode/ripgrep now resolves rgPath to the new location at runtime.
+      nodeModulesPath =
+        if hostPlatform.isDarwin then
+          "Contents/Resources/app/node_modules"
+        else
+          "resources/app/node_modules";
+      cursorRipgrepPlatform =
+        {
+          x86_64-linux = "linux-x64";
+          aarch64-linux = "linux-arm64";
+          x86_64-darwin = "darwin-x64";
+          aarch64-darwin = "darwin-arm64";
+        }
+        .${hostPlatform.system} or (throw "code-cursor: unknown platform ${hostPlatform.system}");
+      oldRipgrep = "${nodeModulesPath}/@vscode/ripgrep/bin/rg";
+      cursorRipgrep = "${nodeModulesPath}/@cursor/ripgrep-${cursorRipgrepPlatform}/bin/rg";
+    in
+    {
+      # buildVscode's postPatch expects rg at the old @vscode/ripgrep path.
+      # Put a placeholder there so that step succeeds, then apply the same
+      # treatment to the real binary at the new @cursor path.
+      prePatch = (oldAttrs.prePatch or "") + ''
+        mkdir -p "$(dirname "${oldRipgrep}")"
+        touch "${oldRipgrep}"
       '';
-    postInstall =
-      (oldAttrs.postInstall or "")
-      + lib.optionalString hostPlatform.isLinux ''
-        install -Dm644 ../mime/packages/cursor-workspace.xml -t $out/share/mime/packages
-        rm -f $out/lib/cursor/resources/appimageupdatetool.AppImage
-      '';
-  })
+
+      postPatch =
+        (oldAttrs.postPatch or "")
+        + (
+          if hostPlatform.isLinux then
+            ''
+              rm "${oldRipgrep}"
+              rm "${cursorRipgrep}"
+              ln -s ${lib.getExe ripgrep} "${cursorRipgrep}"
+            ''
+          else
+            ''
+              chmod +x "${cursorRipgrep}"
+            ''
+        );
+
+      autoPatchelfIgnoreMissingDeps =
+        (oldAttrs.autoPatchelfIgnoreMissingDeps or [ ])
+        ++ lib.optionals (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMusl) [
+          "libc.musl-*.so.*" # musl-based node modules are not used on glibc systems
+        ];
+
+      preFixup =
+        (oldAttrs.preFixup or "")
+        + lib.optionalString hostPlatform.isLinux ''
+          sed -i '/^Keywords=/a MimeType=application/x-cursor-workspace;' \
+            $out/share/applications/cursor.desktop
+        '';
+      postInstall =
+        (oldAttrs.postInstall or "")
+        + lib.optionalString hostPlatform.isLinux ''
+          install -Dm644 ../mime/packages/cursor-workspace.xml -t $out/share/mime/packages
+          rm -f $out/lib/cursor/resources/appimageupdatetool.AppImage
+        '';
+    }
+  )
diff --git a/pkgs/by-name/co/code-cursor/sources.json b/pkgs/by-name/co/code-cursor/sources.json
index 435bcc940b91..15747ee0b8aa 100644
--- a/pkgs/by-name/co/code-cursor/sources.json
+++ b/pkgs/by-name/co/code-cursor/sources.json
@@ -1,18 +1,18 @@
 {
-  "version": "3.27.22",
-  "vscodeVersion": "1.128.0",
+  "version": "3.35.4",
+  "vscodeVersion": "1.150.0",
   "sources": {
     "x86_64-linux": {
-      "url": "https://downloads.cursor.com/production/b1aa50cb6db84fd3e8c808259cb172ea73425c1f/linux/x64/Cursor-3.27.22-x86_64.AppImage",
-      "hash": "sha256-TbL+Na4ZIwHdWzQjedCgQavb3W2QKe/ggwCM/aoC+A4="
+      "url": "https://downloads.cursor.com/production/212f328bc5d0111a7380463c78912885b648b440/linux/x64/Cursor-3.35.4-x86_64.AppImage",
+      "hash": "sha256-smbGHO9vVAFxR9K6Rw3Wp9Xt7XEewiyhoJJILLWj/Gk="
     },
     "aarch64-linux": {
-      "url": "https://downloads.cursor.com/production/b1aa50cb6db84fd3e8c808259cb172ea73425c1f/linux/arm64/Cursor-3.27.22-aarch64.AppImage",
-      "hash": "sha256-GVUcHT/EySvqzilrQVgVynh1FtW1omrECFiKrv/mmRQ="
+      "url": "https://downloads.cursor.com/production/212f328bc5d0111a7380463c78912885b648b440/linux/arm64/Cursor-3.35.4-aarch64.AppImage",
+      "hash": "sha256-X3XdgqJcgvQgEov7zLVNaaMXxJKAzHNwdV9WBIw2mdE="
     },
     "aarch64-darwin": {
-      "url": "https://downloads.cursor.com/production/b1aa50cb6db84fd3e8c808259cb172ea73425c1f/darwin/arm64/Cursor-darwin-arm64.dmg",
-      "hash": "sha256-/ZKI1n8X2FENGbmqPa+CBMY2N383SCc7wPvdONaRlYA="
+      "url": "https://downloads.cursor.com/production/212f328bc5d0111a7380463c78912885b648b440/darwin/arm64/GrokBuild-darwin-arm64.dmg",
+      "hash": "sha256-ubWeXvSXUeGZdyA5/pFdWmNhjvH22GBFPRqEDgg2vEw="
     }
   }
 }
