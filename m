From: "Manav Rathi" <mx4492@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] txt2man: enable darwin platform
Date: Thu, 08 Sep 2016 07:29:28 +0000
Message-ID: <18417.patch.1a2b47463b45@nixpkgs.nixlore.dev>
In-Reply-To: <18417@nixpkgs.nixlore.dev>
References: <18417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18417/commits/1a2b47463b45c2b05ec80ade28781afc986576af
X-GitHub-Login: mx4492
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on Mac OS X 10.10, Nix 1.11.4 with:

    nix-build -A txt2man
    result/txt2man
---
 pkgs/tools/misc/txt2man/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/txt2man/default.nix b/pkgs/tools/misc/txt2man/default.nix
index 3b7730347ac5..3c894611f692 100644
--- a/pkgs/tools/misc/txt2man/default.nix
+++ b/pkgs/tools/misc/txt2man/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     description = "Convert flat ASCII text to man page format";
     homepage = http://mvertes.free.fr/;
     license = stdenv.lib.licenses.gpl2;
-    platforms = stdenv.lib.platforms.linux;
+    platforms = with stdenv.lib.platforms; linux ++ darwin;
     maintainers = with stdenv.lib.maintainers; [ bjornfor ];
   };
 }
