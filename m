From: "Johannes Rosenberger" <johannes.rosenberger@jorsn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] epson-workforce-635-nx625-series: use lib.fetchurl
Date: Mon, 14 Jan 2019 13:45:05 +0000
Message-ID: <53942.patch.71f66e4811f4@nixpkgs.nixlore.dev>
In-Reply-To: <53942@nixpkgs.nixlore.dev>
References: <53942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53942/commits/71f66e4811f4470adfe3a0aa08bd03dad5d476d6
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builtins.fetchurl (was used) cannot access uris not in `allowed-uris`
when built in restricted mode (like ofborg does)
---
 pkgs/misc/drivers/epson-workforce-635-nx625-series/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/drivers/epson-workforce-635-nx625-series/default.nix b/pkgs/misc/drivers/epson-workforce-635-nx625-series/default.nix
index 9b21645c0179..15a7ba3cd3c4 100644
--- a/pkgs/misc/drivers/epson-workforce-635-nx625-series/default.nix
+++ b/pkgs/misc/drivers/epson-workforce-635-nx625-series/default.nix
@@ -12,7 +12,7 @@ in stdenv.mkDerivation rec {
   name = "epson-inkjet-printer-workforce-635-nx625-series";
   version = "1.0.1";
 
-  src = builtins.fetchurl {
+  src = fetchurl {
     url = "https://download.ebz.epson.net/dsc/op/stable/SRPMS/${name}-${version}-1lsb3.2.src.rpm";
     sha256 = "19nb2h0y9rvv6rg7j262f8sqap9kjvz8kmisxnjg1w0v19zb9zf2";
   };
