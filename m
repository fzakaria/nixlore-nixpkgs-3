From: "Nathan" <dhanas.nathan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcsx2: add -DXDG_STD build flag
Date: Sat, 09 Mar 2019 04:07:25 +0000
Message-ID: <57103.patch.636f156b9128@nixpkgs.nixlore.dev>
In-Reply-To: <57103@nixpkgs.nixlore.dev>
References: <57103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57103/commits/636f156b9128d6b95b0aaeee8eb9967d89c2cd1d
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/pcsx2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/emulators/pcsx2/default.nix b/pkgs/misc/emulators/pcsx2/default.nix
index 95e94eeaff51..851c05c0578b 100644
--- a/pkgs/misc/emulators/pcsx2/default.nix
+++ b/pkgs/misc/emulators/pcsx2/default.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
       -DPACKAGE_MODE=TRUE \
       -DPLUGIN_DIR="$out/lib/pcsx2" \
       -DREBUILD_SHADER=TRUE \
+      -DXDG_STD=TRUE \
       ..
   '';
 
