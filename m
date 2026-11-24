From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cef-binary: add libpulseaudio to runpath
Date: Tue, 24 Nov 2026 21:49:49 +0000
Message-ID: <592714.patch.7e9271ff7715@nixpkgs.nixlore.dev>
In-Reply-To: <592714@nixpkgs.nixlore.dev>
References: <592714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592714/commits/7e9271ff77152c8185eab0ce03ab392c6aa60f64
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcef.so dlopens libpulse.so.0. Without it, Chromium falls back to
ALSA.
---
 pkgs/by-name/ce/cef-binary/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index 0d8db5c3ffde..14302b17b04f 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -15,6 +15,7 @@
   pango,
   cairo,
   alsa-lib,
+  libpulseaudio,
   dbus,
   at-spi2-core,
   cups,
@@ -57,6 +58,7 @@ let
     pango
     cairo
     alsa-lib
+    libpulseaudio
     dbus
     at-spi2-core
     cups
