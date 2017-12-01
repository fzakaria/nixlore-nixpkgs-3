From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/42] xorg.fontmiscmisc: make the misc fonts available
Date: Fri, 01 Dec 2017 20:59:32 +0000
Message-ID: <32241.patch.6eddd8081ff1@nixpkgs.nixlore.dev>
In-Reply-To: <32241@nixpkgs.nixlore.dev>
References: <32241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32241/commits/6eddd8081ff1910c03b16d2923923e3b7e30f5da
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xorg was rejecting font directories with symlinks since
db6adec1562346f737babad36ccd11e5b23b3093.
---
 pkgs/servers/x11/xorg/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 1c2553571d40..8f235df2617c 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -60,7 +60,7 @@ in
       ''
         ALIASFILE=${xorg.fontalias}/share/fonts/X11/misc/fonts.alias
         test -f $ALIASFILE
-        ln -s $ALIASFILE $out/lib/X11/fonts/misc/fonts.alias
+        cp $ALIASFILE $out/lib/X11/fonts/misc/fonts.alias
       '';
   };
 
