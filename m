From: "wmapp" <anon@anon>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Inherit patches to allow user customization.
Date: Tue, 02 Aug 2016 13:50:21 +0000
Message-ID: <17451.patch.27c68f76d282@nixpkgs.nixlore.dev>
In-Reply-To: <17451@nixpkgs.nixlore.dev>
References: <17451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17451/commits/27c68f76d28231d33db41c6e2cb28257469fba7e
X-GitHub-Login: wmapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/ratpoison/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/window-managers/ratpoison/default.nix b/pkgs/applications/window-managers/ratpoison/default.nix
index e550f9fdd83f..9fdfe7e1269f 100644
--- a/pkgs/applications/window-managers/ratpoison/default.nix
+++ b/pkgs/applications/window-managers/ratpoison/default.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
       libX11 inputproto libXt libXpm libXft libXtst xextproto libXi
       fontconfig freetype readline ];
 
+  inherit patches;
+
   meta = with stdenv.lib; {
     homepage = "http://www.nongnu.org/ratpoison/";
     description = "Simple mouse-free tiling window manager";
