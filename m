From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] zbar: drop Perl dependency
Date: Mon, 09 Sep 2019 23:20:19 +0000
Message-ID: <68389.patch.86f3b3f62827@nixpkgs.nixlore.dev>
In-Reply-To: <68389@nixpkgs.nixlore.dev>
References: <68389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68389/commits/86f3b3f6282723065f15b8f7642fdcb6d6224db7
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not appear to be necessary
---
 pkgs/tools/graphics/zbar/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/graphics/zbar/default.nix b/pkgs/tools/graphics/zbar/default.nix
index c3a1d63f9116..69737461929c 100644
--- a/pkgs/tools/graphics/zbar/default.nix
+++ b/pkgs/tools/graphics/zbar/default.nix
@@ -3,7 +3,6 @@
 , fetchFromGitHub
 , imagemagickBig
 , pkgconfig
-, perl
 , libX11
 , libv4l
 , qt5
@@ -39,7 +38,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     imagemagickBig
-    perl
     libX11
   ] ++ lib.optionals enableDbus [
     dbus
