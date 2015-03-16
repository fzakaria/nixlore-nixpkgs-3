From: "Bence Fabian" <begnoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove DESTDIR and don't strip
Date: Mon, 16 Mar 2015 16:51:01 +0000
Message-ID: <6835.patch.ba6aee260ebc@nixpkgs.nixlore.dev>
In-Reply-To: <6835@nixpkgs.nixlore.dev>
References: <6835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6835/commits/ba6aee260ebcc93c27d050f1afde49b8b02850d9
X-GitHub-Login: bencef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/alsa-firmware/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/alsa-firmware/default.nix b/pkgs/os-specific/linux/alsa-firmware/default.nix
index 9802992434ec..d636e55f3379 100644
--- a/pkgs/os-specific/linux/alsa-firmware/default.nix
+++ b/pkgs/os-specific/linux/alsa-firmware/default.nix
@@ -15,9 +15,7 @@ stdenv.mkDerivation rec {
     --with-hotplug-dir=$(out)/lib/firmware
   '';
 
-  installFlags = ''
-    DESTDIR=$(out)
-  '';
+  dontStrip = true;
 
   postInstall = ''
     # These are lifted from the Arch PKGBUILD
