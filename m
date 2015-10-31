From: =?utf-8?q?St=C3=A9phane_Jourdois?= <sjourdois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xdg-utils: allow build on darwin
Date: Sat, 31 Oct 2015 14:23:37 +0000
Message-ID: <10750.patch.12835b053189@nixpkgs.nixlore.dev>
In-Reply-To: <10750@nixpkgs.nixlore.dev>
References: <10750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10750/commits/12835b053189238742b315854c29ee1ab247dedd
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xdg-utils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
index a8915e38d375..23b406c2d43f 100644
--- a/pkgs/tools/X11/xdg-utils/default.nix
+++ b/pkgs/tools/X11/xdg-utils/default.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation rec {
     description = "A set of command line tools that assist applications with a variety of desktop integration tasks";
     license = if mimiSupport then licenses.gpl2 else licenses.free;
     maintainers = [ maintainers.eelco ];
-    platforms = platforms.linux;
+    platforms = platforms.all;
   };
 }
