From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hostapd: add patches for CVE-2026-151535
Date: Sat, 19 Dec 2026 21:56:01 +0000
Message-ID: <604816.patch.06b8302b3b30@nixpkgs.nixlore.dev>
In-Reply-To: <604816@nixpkgs.nixlore.dev>
References: <604816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604816/commits/06b8302b3b307d4fa0be65243fe9a8fc267d7865
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://tracker.security.nixos.org/issues/NIXPKGS-2026-3990

(cherry picked from commit 4005a159926a6bdd4c399c75b49cf9e0395c0fbc)
---
 pkgs/by-name/ho/hostapd/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/ho/hostapd/package.nix b/pkgs/by-name/ho/hostapd/package.nix
index 33815f3ccd47..33521041ae8a 100644
--- a/pkgs/by-name/ho/hostapd/package.nix
+++ b/pkgs/by-name/ho/hostapd/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   pkg-config,
   libnl,
   openssl,
@@ -32,6 +33,19 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://raw.githubusercontent.com/openwrt/openwrt/eefed841b05c3cd4c65a78b50ce0934d879e6acf/package/network/services/hostapd/patches/300-noscan.patch";
       sha256 = "08p5frxhpq1rp2nczkscapwwl8g9nc4fazhjpxic5bcbssc3sb00";
     })
+
+    # CVE-2026-151535: heap out-of-bounds access in wpa_verify_key_mic()
+    # https://tracker.security.nixos.org/issues/NIXPKGS-2026-3990
+    (fetchpatch {
+      name = "CVE-2026-151535-1.patch";
+      url = "https://git.w1.fi/cgit/hostap/patch/?id=7da34adc7607970bbf8259c66a9888837b037b34";
+      hash = "sha256-brNd2wHRaGYpWxd4RMuX4DXlQcIJhVZs77Tp6hpqFeo=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-151535-2.patch";
+      url = "https://git.w1.fi/cgit/hostap/patch/?id=09891aa1c512215547c5ec5eafa896c486fdb171";
+      hash = "sha256-USrUF2TM5L5mORtdhDEffkGQ/P428enOsrXzHbSWESQ=";
+    })
   ];
 
   outputs = [
