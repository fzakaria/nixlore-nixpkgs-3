From: =?utf-8?q?Viorel-C=C4=83t=C4=83lin_R=C4=83pi=C8=9Beanu?= <rapiteanu.catalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speex: fix CVE-2026-116741
Date: Wed, 16 Dec 2026 22:31:39 +0000
Message-ID: <603434.patch.92324f87e65f@nixpkgs.nixlore.dev>
In-Reply-To: <603434@nixpkgs.nixlore.dev>
References: <603434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603434/commits/92324f87e65f690358e8f01b174211609478550b
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: DeepSeek Harness (DeepSeek-V4.1-Flash)
---
 pkgs/development/libraries/speex/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/speex/default.nix b/pkgs/development/libraries/speex/default.nix
index 91ba065e6d7a..3ec2ff596a56 100644
--- a/pkgs/development/libraries/speex/default.nix
+++ b/pkgs/development/libraries/speex/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch2,
   autoreconfHook,
   pkg-config,
   fftw,
@@ -19,6 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-S0TU8rOKNwotmKeDKf78VqDPk9HBvnACkhe6rmYo/uo=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "CVE-2026-116741.patch";
+      url = "https://github.com/xiph/speex/commit/09b569d1b437e5edccf3406a38714ad795e46d38.patch?full_index=1";
+      hash = "sha256-BKFAZ67cW5WiNeV13+xG4s9FCxSm/OxGYaonz0djC8s=";
+    })
+  ];
+
   postPatch = ''
     sed -i '/AC_CONFIG_MACRO_DIR/i PKG_PROG_PKG_CONFIG' configure.ac
   '';
