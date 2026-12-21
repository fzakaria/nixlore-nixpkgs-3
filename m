From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ucto: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:36:51 +0000
Message-ID: <605500.patch.c4d4dda44e32@nixpkgs.nixlore.dev>
In-Reply-To: <605500@nixpkgs.nixlore.dev>
References: <605500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605500/commits/c4d4dda44e32c862585406b60ee8d9a60a4d69c7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/uc/ucto/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uc/ucto/package.nix b/pkgs/by-name/uc/ucto/package.nix
index f095ca1ca7ff..bd029cdd92de 100644
--- a/pkgs/by-name/uc/ucto/package.nix
+++ b/pkgs/by-name/uc/ucto/package.nix
@@ -29,14 +29,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-KIhZdSPmgRmyo4Lze51qR2sBF9NQzQ8zZrx7HwX/T00=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    libtool
+    autoconf-archive
   ];
   buildInputs = [
     bzip2
-    libtool
-    autoconf-archive
     icu
     libtar
     libxml2
