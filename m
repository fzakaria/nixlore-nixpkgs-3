From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/device-tree: fix overlays in the Nix store
Date: Fri, 29 Nov 2019 05:37:15 +0000
Message-ID: <74582.patch.b105080cbacc@nixpkgs.nixlore.dev>
In-Reply-To: <74582@nixpkgs.nixlore.dev>
References: <74582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74582/commits/b105080cbacc194085cab0e8f3efe20abf49d961
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/device-tree/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/device-tree/default.nix b/pkgs/os-specific/linux/device-tree/default.nix
index 13d819a08a5b..192caf95adb6 100644
--- a/pkgs/os-specific/linux/device-tree/default.nix
+++ b/pkgs/os-specific/linux/device-tree/default.nix
@@ -5,7 +5,7 @@ with stdenvNoCC.lib; {
     name = "device-tree-overlays";
     nativeBuildInputs = [ dtc findutils ];
     buildCommand = let
-      quotedDtbos = concatMapStringsSep " " (o: "\"${toString o}\"") (toList overlays);
+      quotedDtbos = concatMapStringsSep " " (o: "\"${o}\"") (toList overlays);
     in ''
       for dtb in $(find ${base} -name "*.dtb" ); do
         outDtb=$out/$(realpath --relative-to "${base}" "$dtb")
