From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] openbox: support cross in postBuild
Date: Thu, 24 Dec 2026 02:22:55 +0000
Message-ID: <606748.patch.d69343328bd8@nixpkgs.nixlore.dev>
In-Reply-To: <606748@nixpkgs.nixlore.dev>
References: <606748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606748/commits/d69343328bd89c6c7d5daa870063106f4a777d1b
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for `selinux-sandbox` to cross build.
---
 pkgs/by-name/op/openbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openbox/package.nix b/pkgs/by-name/op/openbox/package.nix
index b97a3d11a314..516df0a0cc4a 100644
--- a/pkgs/by-name/op/openbox/package.nix
+++ b/pkgs/by-name/op/openbox/package.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  postBuild = "gcc -O2 -o setlayout $(pkg-config --cflags --libs x11) $setlayoutSrc";
+  postBuild = "$CC -O2 -o setlayout $($PKG_CONFIG --cflags --libs x11) $setlayoutSrc";
 
   # Openbox needs XDG_DATA_DIRS set or it can't find its default theme
   postInstall = ''
