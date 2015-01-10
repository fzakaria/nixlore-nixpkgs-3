From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enlightenment: import dialog fix
Date: Sat, 10 Jan 2015 03:39:17 +0000
Message-ID: <5682.patch.d9e7464edf1c@nixpkgs.nixlore.dev>
In-Reply-To: <5682@nixpkgs.nixlore.dev>
References: <5682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5682/commits/d9e7464edf1c58dbbdccb0f43d93866a4767d1e1
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/e19/enlightenment.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/e19/enlightenment.nix b/pkgs/desktops/e19/enlightenment.nix
index 02646083f349..58c251cb533e 100644
--- a/pkgs/desktops/e19/enlightenment.nix
+++ b/pkgs/desktops/e19/enlightenment.nix
@@ -17,6 +17,9 @@ stdenv.mkDerivation rec {
 
     substituteInPlace src/modules/xkbswitch/e_mod_parse.c \
       --replace "/usr/share/X11/xkb/rules/xorg.lst" "${xkeyboard_config}/share/X11/xkb/rules/base.lst"
+
+    substituteInPlace "src/bin/e_import_config_dialog.c" \
+      --replace "e_prefix_bin_get()" "\"${e19.efl}/bin\""
   '';
 
   enableParallelBuilding = true;
