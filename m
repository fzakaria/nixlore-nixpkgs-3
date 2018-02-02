From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! rofi: 1.4.2 -> 1.5.0
Date: Fri, 02 Feb 2018 08:40:34 +0000
Message-ID: <34519.patch.ec1d92b1a5c8@nixpkgs.nixlore.dev>
In-Reply-To: <34519@nixpkgs.nixlore.dev>
References: <34519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34519/commits/ec1d92b1a5c84fcb36654bb11e7c0eff98a03e86
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
index 03414375d9bf..b265ae8a9bbb 100644
--- a/pkgs/applications/misc/rofi/default.nix
+++ b/pkgs/applications/misc/rofi/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
     patchShebangs "script"
     # root not present in build /etc/passwd
     sed -i 's/~root/~nobody/g' test/helper-expand.c
+
+    export HOME="$(mktemp -d)"
   '';
 
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
