From: "Vladimir Still" <xstill@fi.muni.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tmpwatch: Add platforms to meta (unix). According to web pages of tmpwatch it seems that it can be build on unixes (Mac OS X, solaris). Not much information is here though.
Date: Fri, 13 Dec 2013 09:43:27 +0000
Message-ID: <1377.patch.7067fe7a6fb0@nixpkgs.nixlore.dev>
In-Reply-To: <1377@nixpkgs.nixlore.dev>
References: <1377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1377/commits/7067fe7a6fb07ce3b9885e761f6a963e2954070c
X-GitHub-Login: vlstill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmpwatch/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/tmpwatch/default.nix b/pkgs/tools/misc/tmpwatch/default.nix
index 2257fb50293b..befe517c225c 100644
--- a/pkgs/tools/misc/tmpwatch/default.nix
+++ b/pkgs/tools/misc/tmpwatch/default.nix
@@ -13,5 +13,6 @@ stdenv.mkDerivation rec {
     description = "The tmpwatch utility recursively searches through specified directories and removes files which have not been accessed in a specified period of time.";
     licence = "GPLv2";
     maintainers = with stdenv.lib.maintainers; [ vlstill ];
+    platforms = stdenv.lib.platforms.unix;
   };
 }
