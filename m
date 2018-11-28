From: =?utf-8?q?Fernando_Paredes_Garc=C3=ADa?= <fernando@develcuy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Bug fix: branding icon not found
Date: Wed, 28 Nov 2018 03:43:35 +0000
Message-ID: <51161.patch.c134182910e1@nixpkgs.nixlore.dev>
In-Reply-To: <51161@nixpkgs.nixlore.dev>
References: <51161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161/commits/c134182910e19ba9f1ea263de27fc118ad50daea
X-GitHub-Login: DevElCuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/palemoon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
index 0ecd24790800..0f3993648324 100644
--- a/pkgs/applications/networking/browsers/palemoon/default.nix
+++ b/pkgs/applications/networking/browsers/palemoon/default.nix
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
     for n in 16 22 24 32 48 256; do
       size=$n"x"$n
       mkdir -p $out/share/icons/hicolor/$size/apps
-      cp $src/browser/branding/official/default$n.png \
+      cp $src/application/palemoon/branding/official/$n.png \
          $out/share/icons/hicolor/$size/apps/palemoon.png
     done
 
