From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iconpack-obsidian: restrict platforms to linux
Date: Mon, 07 May 2018 13:11:40 +0000
Message-ID: <40123.patch.084efc26e728@nixpkgs.nixlore.dev>
In-Reply-To: <40123@nixpkgs.nixlore.dev>
References: <40123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40123/commits/084efc26e728ed801283375438b524a3bc5c41a6
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/iconpack-obsidian/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/icons/iconpack-obsidian/default.nix b/pkgs/data/icons/iconpack-obsidian/default.nix
index efcaa1cbc53e..b033f510f0b9 100644
--- a/pkgs/data/icons/iconpack-obsidian/default.nix
+++ b/pkgs/data/icons/iconpack-obsidian/default.nix
@@ -28,7 +28,8 @@ stdenv.mkDerivation rec {
     description = "Gnome Icon Pack based upon Faenza";
     homepage = https://github.com/madmaxms/iconpack-obsidian;
     license = licenses.lgpl3;
-    platforms = platforms.all;
+    # darwin cannot deal with file names differing only in case
+    platforms = platforms.linux;
     maintainers = [ maintainers.romildo ];
   };
 }
