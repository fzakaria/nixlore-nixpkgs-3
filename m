From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qq: remove libgcrypt by replacing libssh2 with the nixpkgs version
Date: Sat, 19 Dec 2026 13:24:07 +0000
Message-ID: <604655.patch.0d6a297a16b5@nixpkgs.nixlore.dev>
In-Reply-To: <604655@nixpkgs.nixlore.dev>
References: <604655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604655/commits/0d6a297a16b58ac47a51b39d0bd144b2c2bcac8b
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qq/qq/linux.nix   | 6 ++++--
 pkgs/by-name/qq/qq/package.nix | 1 -
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qq/qq/linux.nix b/pkgs/by-name/qq/qq/linux.nix
index 8e04da4429ca..01e69c13c0e3 100644
--- a/pkgs/by-name/qq/qq/linux.nix
+++ b/pkgs/by-name/qq/qq/linux.nix
@@ -16,7 +16,6 @@
   gtk3,
   libdrm,
   libpulseaudio,
-  libgcrypt,
   libkrb5,
   libgbm,
   nss,
@@ -56,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libdrm
     libpulseaudio
-    libgcrypt
     libkrb5
     libgbm
     nss
@@ -98,6 +96,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     # https://aur.archlinux.org/cgit/aur.git/commit/?h=linuxqq&id=f7644776ee62fa20e5eb30d0b1ba832513c77793
     rm -r $out/opt/QQ/resources/app/libssh2.so.1
+    rm -f $out/opt/QQ/resources/app/avsdk/bugly/libssh2.so.1
+
+    ln -s ${libssh2}/lib/libssh2.so.1 \
+      $out/opt/QQ/resources/app/avsdk/bugly/libssh2.so.1
 
     # https://github.com/microcai/gentoo-zh/commit/06ad5e702327adfe5604c276635ae8a373f7d29e
     ln -s ${libayatana-appindicator}/lib/libayatana-appindicator3.so \
diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
index 525bb18ce1f0..0b7cfc47782b 100644
--- a/pkgs/by-name/qq/qq/package.nix
+++ b/pkgs/by-name/qq/qq/package.nix
@@ -22,7 +22,6 @@
   libayatana-appindicator,
   libdrm,
   libgbm,
-  libgcrypt,
   libkrb5,
   libnotify,
   libpulseaudio,
