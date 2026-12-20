From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] steam: use glibc_multi only on x86_64
Date: Sun, 20 Dec 2026 20:18:26 +0000
Message-ID: <605185.patch.2723ff380a9d@nixpkgs.nixlore.dev>
In-Reply-To: <605185@nixpkgs.nixlore.dev>
References: <605185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605185/commits/2723ff380a9db39c794c7a21adcfe9592bb6e888
X-GitHub-Login: keenanweaver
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
