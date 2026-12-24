From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] openbox: support cross in postBuild
Date: Thu, 24 Dec 2026 03:41:47 +0000
Message-ID: <606769.patch.09723b0c9766@nixpkgs.nixlore.dev>
In-Reply-To: <606769@nixpkgs.nixlore.dev>
References: <606769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606769/commits/09723b0c9766b3819344fd34236cf5f4ca786bd0
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for `selinux-sandbox` to cross build.

(cherry picked from commit d69343328bd89c6c7d5daa870063106f4a777d1b)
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
