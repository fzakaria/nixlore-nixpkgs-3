From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Moving location of patch file to a more permanent place
Date: Sat, 03 Feb 2018 16:50:50 +0000
Message-ID: <34559.patch.20395a173fdb@nixpkgs.nixlore.dev>
In-Reply-To: <34559@nixpkgs.nixlore.dev>
References: <34559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34559/commits/20395a173fdb35d1fa9f24fa193cd65c42a883d5
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/zfs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
index 84601398c0c5..54725f9d66f6 100644
--- a/pkgs/os-specific/linux/zfs/default.nix
+++ b/pkgs/os-specific/linux/zfs/default.nix
@@ -192,7 +192,7 @@ in {
     extraPatches = [
       # Mic92's patch updated for current zfs master
       (fetchpatch {
-        url = "https://github.com/sjau/zfs/commit/72591199b36e4b4bddb6650717b5bb3121d508da.patch";
+        url = "https://raw.githubusercontent.com/sjau/nix-expressions/master/customPatches/nixos-zfs-2018-02-02.patch";
         sha256 = "1vy0jv8q1zg778j6pf75acy89h2vlc4smy64incp6bdsykvy6xkb";
       })
     ];
