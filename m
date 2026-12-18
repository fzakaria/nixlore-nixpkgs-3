From: "Nishimara" <59232119+Nishimara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadlock-mod-manager: add copyDesktopItems
Date: Fri, 18 Dec 2026 21:07:32 +0000
Message-ID: <604404.patch.5a33cc21a547@nixpkgs.nixlore.dev>
In-Reply-To: <604404@nixpkgs.nixlore.dev>
References: <604404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604404/commits/5a33cc21a547b67e5a628fd4f969832d770ca865
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deadlock-mod-manager/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/deadlock-mod-manager/package.nix b/pkgs/by-name/de/deadlock-mod-manager/package.nix
index 5b2691e0cb91..e40142d4a5f3 100644
--- a/pkgs/by-name/de/deadlock-mod-manager/package.nix
+++ b/pkgs/by-name/de/deadlock-mod-manager/package.nix
@@ -23,6 +23,7 @@
   openssl,
   bzip2,
   makeDesktopItem,
+  copyDesktopItems,
   fontconfig,
   libayatana-appindicator,
   writeShellApplication,
@@ -117,6 +118,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
     protobuf
     wrapGAppsHook3
+    copyDesktopItems
   ]
   ++ (
     if withCef then
