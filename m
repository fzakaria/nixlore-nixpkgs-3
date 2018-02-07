From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] xjump: taking review into account
Date: Wed, 07 Feb 2018 17:55:19 +0000
Message-ID: <34706.patch.d697a404ab8d@nixpkgs.nixlore.dev>
In-Reply-To: <34706@nixpkgs.nixlore.dev>
References: <34706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34706/commits/d697a404ab8ded5ba043a25f9ffe83a3d600a051
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xjump/default.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/games/xjump/default.nix b/pkgs/games/xjump/default.nix
index 7fd89777a9ef..520b7ccdfb9b 100644
--- a/pkgs/games/xjump/default.nix
+++ b/pkgs/games/xjump/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, gcc, autoconf, automake, xorg, ... }:
+{ stdenv, fetchFromGitHub, autoconf, automake, libX11, libXt, libXpm, libXaw, localStateDir?"/var" }:
 
 stdenv.mkDerivation rec {
   name = "xjump-${version}";
@@ -9,19 +9,13 @@ stdenv.mkDerivation rec {
     rev = "e7f20fb8c2c456bed70abb046c1a966462192b80";
     sha256 = "0hq4739cvi5a47pxdc0wwkj2lmlqbf1xigq0v85qs5bq3ixmq2f7";
   };
-  buildInputs = [ gcc autoconf automake xorg.libX11 xorg.libXt xorg.libXpm xorg.libXaw ];
-  preConfigure = ''
-    autoreconf --install
-  '';
-  installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share/xjump
-    install -m 755 xjump $out/bin
-    cp -R themes $out/share/xjump
-  '';
+  nativeBuildInputs = [ autoconf automake ];
+  buildInputs = [ libX11 libXt libXpm libXaw ];
+  preConfigure = "autoreconf --install";
+  configureFlags = ["--localstatedir=${localStateDir}"];
+
   meta = with stdenv.lib; {
     description = "The falling tower game";
     maintainers = with maintainers; [ pmeunier ];
-    platforms = platforms.linux;
   };
 }
