From: "xen" <jojoceanus@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] throne: provide GSettings runtime dependencies for system proxy
Date: Sat, 26 Dec 2026 10:58:39 +0000
Message-ID: <607598.patch.2ecf442039de@nixpkgs.nixlore.dev>
In-Reply-To: <607598@nixpkgs.nixlore.dev>
References: <607598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607598/commits/2ecf442039de3d9407565b0bf2e57bd83a016c6f
X-GitHub-Login: x3ng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (OpenAI GPT-6.3 Astra)
---
 pkgs/by-name/th/throne/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
index 8e82820db97e..a0b2a289a57e 100644
--- a/pkgs/by-name/th/throne/package.nix
+++ b/pkgs/by-name/th/throne/package.nix
@@ -14,6 +14,8 @@
   copyDesktopItems,
   ninja,
 
+  glib,
+  gsettings-desktop-schemas,
   qt6Packages,
 }:
 
@@ -82,7 +84,9 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 Throne -t "$out/share/throne/"
     install -Dm644 "$src/res/public/Throne.png" -t "$out/share/icons/hicolor/512x512/apps/"
 
-    makeQtWrapper "$out/share/throne/Throne" "$out/bin/Throne"
+    makeQtWrapper "$out/share/throne/Throne" "$out/bin/Throne" \
+      --prefix PATH : "${lib.makeBinPath [ glib ]}" \
+      --prefix XDG_DATA_DIRS : "${glib.getSchemaDataDirPath gsettings-desktop-schemas}"
 
     ln -s ${finalAttrs.passthru.core}/bin/ThroneCore "$out/share/throne/ThroneCore"
 
