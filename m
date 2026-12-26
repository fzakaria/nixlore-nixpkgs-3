From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass: enable Wayland support by default on Linux
Date: Sat, 26 Dec 2026 16:40:22 +0000
Message-ID: <607695.patch.747de2e25e68@nixpkgs.nixlore.dev>
In-Reply-To: <607695@nixpkgs.nixlore.dev>
References: <607695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607695/commits/747de2e25e684716c50c4cecc171b14c3a2d086b
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pass/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pass/package.nix b/pkgs/by-name/pa/pass/package.nix
index d7fc4bb943b7..17f42a7e2dba 100644
--- a/pkgs/by-name/pa/pass/package.nix
+++ b/pkgs/by-name/pa/pass/package.nix
@@ -26,7 +26,7 @@
   dmenu ? null,
   x11Support ? !stdenv.hostPlatform.isDarwin,
   dmenuSupport ? (x11Support || waylandSupport),
-  waylandSupport ? false,
+  waylandSupport ? lib.meta.availableOn stdenv.hostPlatform wl-clipboard,
   wl-clipboard ? null,
   ydotool ? null,
   dmenu-wayland ? null,
