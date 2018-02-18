From: "xeji" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Revert "libvirt-glib: should build on Darwin"
Date: Sun, 18 Feb 2018 22:25:37 +0000
Message-ID: <35151.patch.bd83899f695b@nixpkgs.nixlore.dev>
In-Reply-To: <35151@nixpkgs.nixlore.dev>
References: <35151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35151/commits/bd83899f695b0f2f54482e0ee3f14303a9d7dfec
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... but it doesn't (needs libcap-ng)

This reverts commit 77959471314fb2892ec48d2275e48f839d908d2f.
---
 pkgs/development/libraries/libvirt-glib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libvirt-glib/default.nix b/pkgs/development/libraries/libvirt-glib/default.nix
index ba4a96d41624..83b2983d9c4b 100644
--- a/pkgs/development/libraries/libvirt-glib/default.nix
+++ b/pkgs/development/libraries/libvirt-glib/default.nix
@@ -35,6 +35,6 @@ in stdenv.mkDerivation rec {
     '';
     homepage = http://libvirt.org/;
     license = licenses.lgpl2Plus;
-    platforms = platforms.unix;
+    platforms = platforms.linux;
   };
 }
