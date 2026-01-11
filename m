From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] steam: use glibc_multi only on x86_64
Date: Sun, 11 Jan 2026 05:18:45 +0000
Message-ID: <478929.patch.edd04a28ca72@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/edd04a28ca7254885706ad21c59ab2f52d6f907e
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/steam/package.nix b/pkgs/by-name/st/steam/package.nix
index d6dcc756c7ff..9f196cdd9191 100644
--- a/pkgs/by-name/st/steam/package.nix
+++ b/pkgs/by-name/st/steam/package.nix
@@ -50,7 +50,7 @@ let
             file
             lsb-release # not documented, called from Big Picture
             pciutils # not documented, complains about lspci on startup
-            glibc_multi.bin
+            (if stdenv.hostPlatform.isx86_64 then glibc_multi.bin else glibc.bin)
             usbutils # not documented, complains about lsusb on startup (needed for the 'Enter VR Mode' button to appear)
             xdg-utils # calls xdg-open occasionally
             xz
