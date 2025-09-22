From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/systemd: specify SYSTEMD_KEYMAP_DIRECTORIES
Date: Mon, 22 Sep 2025 05:34:15 +0000
Message-ID: <445146.patch.80941902495d@nixpkgs.nixlore.dev>
In-Reply-To: <445146@nixpkgs.nixlore.dev>
References: <445146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445146/commits/80941902495d1ba13a94cf6ec333523edb6050a7
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250922053415.4plPZcAo6Hu_W53Rc8lDlcgizQIkpEwZZ-xeJ9P7v3c@z>

---
 nixos/modules/system/boot/systemd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index ff20b2fd03b8..3689ad1546e6 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -648,6 +648,7 @@ in
 
     environment.variables = {
       SYSTEMD_XKB_DIRECTORY = "/etc/X11/xkb";
+      SYSTEMD_KEYMAP_DIRECTORIES = "/etc/kbd/keymaps";
     };
 
     environment.etc =
