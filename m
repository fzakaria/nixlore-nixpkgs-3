From: "Johannes Rosenberger" <johannes.rosenberger@jorsn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] epson-workforce-635-nx625-series: use lib.fetchurl
Date: Sat, 20 Oct 2018 15:00:12 +0000
Message-ID: <48752.patch.e0809da91bae@nixpkgs.nixlore.dev>
In-Reply-To: <48752@nixpkgs.nixlore.dev>
References: <48752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48752/commits/e0809da91bae49b8bb560eaffc2b9e906c1a69b4
X-GitHub-Login: jorsn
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
