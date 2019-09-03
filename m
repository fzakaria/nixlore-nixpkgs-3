From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/hardware.deviceTree: filter no-op overlays
Date: Tue, 03 Sep 2019 07:33:52 +0000
Message-ID: <67989.patch.347ce76e844e@nixpkgs.nixlore.dev>
In-Reply-To: <67989@nixpkgs.nixlore.dev>
References: <67989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67989/commits/347ce76e844e569879421d58dbe9d0e9172b80e3
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/device-tree/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/device-tree/default.nix b/pkgs/os-specific/linux/device-tree/default.nix
index 3412cdd17623..4ed8668bf0dc 100644
--- a/pkgs/os-specific/linux/device-tree/default.nix
+++ b/pkgs/os-specific/linux/device-tree/default.nix
@@ -4,8 +4,9 @@ with stdenvNoCC.lib; {
   # Merge overlays with `fdtoverlay` from `dtc`
   applyOverlays = (base: overlays': stdenvNoCC.mkDerivation (let
     overlays = toList overlays';
+    # We don't support parameters, so filter all `-` overlays.
     overlayPaths = assert all (o: length o.params == 0) overlays;
-      map (o: o.overlay) overlays;
+      remove "-" (map (o: o.overlay) overlays);
   in {
     name = "device-tree-overlays";
     nativeBuildInputs = [ dtc findutils ];
