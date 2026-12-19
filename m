From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wpa_supplicant: add patches for CVE-2026-151535
Date: Sat, 19 Dec 2026 21:56:02 +0000
Message-ID: <604816.patch.d761a1e1d62d@nixpkgs.nixlore.dev>
In-Reply-To: <604816@nixpkgs.nixlore.dev>
References: <604816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604816/commits/d761a1e1d62dbde4a1f193743b377e00a3d5ccca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wpa_supplicant links the same authenticator code (src/ap/wpa_auth.c) for AP, P2P GO, and mesh mode.

https://tracker.security.nixos.org/issues/NIXPKGS-2026-3990

(cherry picked from commit d42be65ff34b60e0e4c691d581e8176da10234a7)
---
 pkgs/by-name/wp/wpa_supplicant/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/wp/wpa_supplicant/package.nix b/pkgs/by-name/wp/wpa_supplicant/package.nix
index 49f144995205..e02b75267c4a 100644
--- a/pkgs/by-name/wp/wpa_supplicant/package.nix
+++ b/pkgs/by-name/wp/wpa_supplicant/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   openssl,
   pkg-config,
   libnl,
@@ -29,6 +30,20 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./multiple-configs.patch
     ./revert-change-breaking-auth-broadcom.patch
+
+    # CVE-2026-151535: heap out-of-bounds access in wpa_verify_key_mic(),
+    # reachable through the AP/P2P GO/mesh authenticator.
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
   ]
   ++ lib.optional unprivileged ./unprivileged-daemon.patch;
 
