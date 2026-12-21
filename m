From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] wol: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:33:44 +0000
Message-ID: <605498.patch.890f7ea8965c@nixpkgs.nixlore.dev>
In-Reply-To: <605498@nixpkgs.nixlore.dev>
References: <605498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605498/commits/890f7ea8965c05d1d37a2dcf8c6fb44b6f8163f6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/wo/wol/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/wo/wol/package.nix b/pkgs/by-name/wo/wol/package.nix
index ba903ed75cdf..dd4fe30b669d 100644
--- a/pkgs/by-name/wo/wol/package.nix
+++ b/pkgs/by-name/wo/wol/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchurl,
   autoreconfHook,
+  bashNonInteractive,
+  libintl,
   perl,
 }:
 
@@ -26,11 +28,19 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_CFLAGS_COMPILE = "-std=gnu17";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     perl # for pod2man in order to get a manpage
     autoreconfHook # for the patch
   ];
 
+  buildInputs = [
+    bashNonInteractive # Shebangs of wol-bootptab and wol-dhcpdconf
+    libintl # NLS where libc has no gettext
+  ];
+
   enableParallelBuilding = true;
 
   meta = {
