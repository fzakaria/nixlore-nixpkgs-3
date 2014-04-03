From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/31] Patch ncurses for GCC 4.8 again...
Date: Thu, 03 Apr 2014 17:17:18 +0000
Message-ID: <2117.patch.88deba1dc906@nixpkgs.nixlore.dev>
In-Reply-To: <2117@nixpkgs.nixlore.dev>
References: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117/commits/88deba1dc906fc6e33ca491402f57889f6123efa
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ncurses/patch-ac | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ncurses/patch-ac b/pkgs/development/libraries/ncurses/patch-ac
index 73578f8a3675..9fa4fe8b4246 100644
--- a/pkgs/development/libraries/ncurses/patch-ac
+++ b/pkgs/development/libraries/ncurses/patch-ac
@@ -7,7 +7,7 @@ $NetBSD: patch-ac,v 1.18 2011/11/01 14:47:46 hans Exp $
  	;;
  solaris2.1[0-9]) #(vi
 +	case "$GCC_VERSION" in 
-+		4.[67].*)
++		4.[678].*)
 +			cf_XOPEN_SOURCE=600
 +			cf_add_cflags=-std=c99
 +			CPPFLAGS="$CPPFLAGS -std=c99"
