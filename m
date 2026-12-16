From: "vipinus" <37501804+vipinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hiddify-app: init at 5.9.15
Date: Wed, 16 Dec 2026 12:22:43 +0000
Message-ID: <603179.patch.37ce2a48e401@nixpkgs.nixlore.dev>
In-Reply-To: <603179@nixpkgs.nixlore.dev>
References: <603179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603179/commits/37ce2a48e401f11bc290f0c0ec4c00317085c9ca
X-GitHub-Login: vipinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-add the package and remove the removed-package alias.

Assisted-by: DeepSeek Harness (deepseek-v4.1-flash)
---
 pkgs/by-name/hi/hiddify-app/package.nix | 44 +++++++++++++++++++++++++
 pkgs/top-level/aliases.nix              |  1 -
 2 files changed, 44 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/hi/hiddify-app/package.nix

diff --git a/pkgs/by-name/hi/hiddify-app/package.nix b/pkgs/by-name/hi/hiddify-app/package.nix
new file mode 100644
index 000000000000..dc94ecfd86b8
--- /dev/null
+++ b/pkgs/by-name/hi/hiddify-app/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+appimageTools.wrapType2 (finalAttrs: {
+  pname = "hiddify-app";
+  version = "5.9.15";
+
+  src = fetchurl {
+    url = "https://github.com/hiddify/hiddify-app/releases/download/v${finalAttrs.version}/Hiddify-Linux-x64.AppImage";
+    hash = "sha256-B+ZWXoR5pnicpkVpJKkc6IbnFn+Dhk8LogvDKOm25Ms=";
+  };
+
+  extraPkgs =
+    p: with p; [
+      libepoxy
+      libayatana-appindicator
+      curl
+      zstd
+    ];
+
+  extraInstallCommands = ''
+    install -Dm644 ${finalAttrs.contents}/hiddify.desktop $out/share/applications/hiddify-app.desktop
+    sed -i -e 's|LD_LIBRARY_PATH=usr/lib hiddify|hiddify-app|g' $out/share/applications/hiddify-app.desktop
+    if [ -d ${finalAttrs.contents}/usr/share/icons ]; then
+      mkdir -p $out/share
+      cp -r ${finalAttrs.contents}/usr/share/icons $out/share/
+    fi
+    if [ -d ${finalAttrs.contents}/usr/share/metainfo ]; then
+      mkdir -p $out/share
+      cp -r ${finalAttrs.contents}/usr/share/metainfo $out/share/
+    fi
+  '';
+
+  meta = {
+    description = "Proxy client for Hiddify";
+    homepage = "https://hiddify.com/";
+    license = lib.licenses.unfree; # GPL-3.0 with additional restrictions
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "hiddify-app";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bfc616f2fd8f..737aa4204f77 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1279,7 +1279,6 @@ mapAliases {
   hexchat = throw "'hexchat' has been removed due to being archived upstream and relying on gtk2."; # Added 2026-07-28
   hiawatha = throw "hiawatha has been removed, since it is no longer actively supported upstream, nor well maintained in nixpkgs"; # Added 2025-09-10
   hibernate = throw "hibernate has been removed due to lack of maintenance"; # Added 2025-09-10
-  hiddify-app = throw "hiddify-app has been removed, since it is unmaintained"; # Added 2025-08-20
   hifiscan = throw "'hifiscan' has been removed due to being archived upstream."; # Added 2026-08-22
   highlight-assertions = throw "'highlight-assertions' has been removed due to lack of upstream maintenance."; # Added 2026-10-15
   hime = throw "hime has been removed because no active release after November 2020, please use `fcitx5` instead."; # Added 2026-10-28
