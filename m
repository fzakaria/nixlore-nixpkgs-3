From: "Steve Trout" <steve.trout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cnijfilter2: specify --datadir for cnijlgmon3
Date: Tue, 28 Nov 2017 17:29:17 +0000
Message-ID: <32144.patch.8bc74a908d7e@nixpkgs.nixlore.dev>
In-Reply-To: <32144@nixpkgs.nixlore.dev>
References: <32144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32144/commits/8bc74a908d7ebffaf2de3572eca1ace2f8b18590
X-GitHub-Login: strout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If --datadir is not given, it uses '${datarootdir}/cnijlgmon3',
with the unsubstituted variable.
---
 pkgs/misc/cups/drivers/cnijfilter2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/cups/drivers/cnijfilter2/default.nix b/pkgs/misc/cups/drivers/cnijfilter2/default.nix
index 3577f5b38b0a..2634b7128719 100644
--- a/pkgs/misc/cups/drivers/cnijfilter2/default.nix
+++ b/pkgs/misc/cups/drivers/cnijfilter2/default.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
         --replace /usr/include/libusb-1.0 \
                   ${libusb.dev}/include/libusb-1.0
       ./autogen.sh --prefix=$out --enable-progpath=$out/bin \
+                   --datadir=$out/share \
                    --enable-libdir=/var/cache/cups
       make
     )
