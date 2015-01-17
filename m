From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] netsniff-ng: don't work around tput now that we have ncurses
Date: Sat, 17 Jan 2015 16:12:38 +0000
Message-ID: <5814.patch.3c3ede970e25@nixpkgs.nixlore.dev>
In-Reply-To: <5814@nixpkgs.nixlore.dev>
References: <5814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5814/commits/3c3ede970e253a7141148989ad3b9da21dafec9b
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/netsniff-ng/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/netsniff-ng/default.nix b/pkgs/tools/networking/netsniff-ng/default.nix
index 0fa4e2db229b..1f10e3c94d40 100644
--- a/pkgs/tools/networking/netsniff-ng/default.nix
+++ b/pkgs/tools/networking/netsniff-ng/default.nix
@@ -14,7 +14,6 @@ stdenv.mkDerivation rec {
 
   # ./configure is not autoGNU but some home-brewn magic
   preConfigure = "patchShebangs configure";
-  postConfigure = "substituteInPlace Makefile --replace ' tput ' ' true '";
 
   # FIXME: missing nacl/libcli and a *working* libnetfilter_conntrack
   # The following tools will be missing: curvetun flowtop mausezahn
