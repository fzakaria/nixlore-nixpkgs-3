From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] netsniff-ng: flowtop is now included
Date: Sat, 17 Jan 2015 16:12:42 +0000
Message-ID: <5814.patch.b37e3f6233ca@nixpkgs.nixlore.dev>
In-Reply-To: <5814@nixpkgs.nixlore.dev>
References: <5814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5814/commits/b37e3f6233ca1c02d64154ecf3c3ce6533d4449e
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/netsniff-ng/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/netsniff-ng/default.nix b/pkgs/tools/networking/netsniff-ng/default.nix
index b7d9cada2591..0c63a32ae164 100644
--- a/pkgs/tools/networking/netsniff-ng/default.nix
+++ b/pkgs/tools/networking/netsniff-ng/default.nix
@@ -16,8 +16,7 @@ stdenv.mkDerivation rec {
   # ./configure is not autoGNU but some home-brewn magic
   preConfigure = "patchShebangs configure";
 
-  # FIXME: missing nacl/libcli and a *working* libnetfilter_conntrack
-  # The following tools will be missing: curvetun flowtop mausezahn
+  # FIXME: add missing nacl to build curvetun
   buildInputs = [ bison flex geoip libcli libnet libnl libnetfilter_conntrack
     libpcap liburcu ncurses perl pkgconfig which zlib ];
 
