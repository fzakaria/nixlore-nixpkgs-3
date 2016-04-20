From: "Sebastian Hagen" <sh_c_git@memespace.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: Set --confloaddir=/etc/mpv.
Date: Wed, 20 Apr 2016 21:35:34 +0000
Message-ID: <14859.patch.0bcd62b7c3fe@nixpkgs.nixlore.dev>
In-Reply-To: <14859@nixpkgs.nixlore.dev>
References: <14859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14859/commits/0bcd62b7c3fea3190d19d0f87c74e1d4b9fb3a14
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes mpv look for the system default config files (mpv.conf and
input.conf) in /etc/mpv as opposed to its nix-store output dir, allowing for
comfortable overriding of these settings.
---
 pkgs/applications/video/mpv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index dd5f25d3a6c6..ecbe2797d312 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
   ++ optional waylandSupport "--enable-wayland";
 
   configurePhase = ''
-    python ${waf} configure --prefix=$out $configureFlags
+    python ${waf} configure --prefix=$out --confloaddir=/etc/mpv $configureFlags
   '';
 
   nativeBuildInputs = [ docutils makeWrapper perl pkgconfig python which ];
