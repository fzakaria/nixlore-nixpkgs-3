From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] bicon: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:54:08 +0000
Message-ID: <605551.patch.a723bffb96dd@nixpkgs.nixlore.dev>
In-Reply-To: <605551@nixpkgs.nixlore.dev>
References: <605551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605551/commits/a723bffb96dd24c7475b039698c43238d3822469
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/bi/bicon/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bicon/package.nix b/pkgs/by-name/bi/bicon/package.nix
index 62a0a8db3b6e..1f3aa11f1520 100644
--- a/pkgs/by-name/bi/bicon/package.nix
+++ b/pkgs/by-name/bi/bicon/package.nix
@@ -25,10 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
     fribidi
     kbd
     xkbutils
-    perl
   ];
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     autoreconfHook
+    kbd # psfaddtable
+    perl # bicon-bdf2psf.pl
     pkg-config
   ];
 
