From: "Frerich Raabe" <raabe@froglogic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Enable dnsmasq on OS X
Date: Thu, 07 Aug 2014 19:59:42 +0000
Message-ID: <3489.patch.1ff81347ecb7@nixpkgs.nixlore.dev>
In-Reply-To: <3489@nixpkgs.nixlore.dev>
References: <3489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3489/commits/1ff81347ecb7ddb64f50eaa7622ee65847694e9c
X-GitHub-Login: frerich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work alright.
---
 pkgs/tools/networking/dnsmasq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/dnsmasq/default.nix b/pkgs/tools/networking/dnsmasq/default.nix
index d8f62913ad50..3074e56105c3 100644
--- a/pkgs/tools/networking/dnsmasq/default.nix
+++ b/pkgs/tools/networking/dnsmasq/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     description = "An integrated DNS, DHCP and TFTP server for small networks";
     homepage = http://www.thekelleys.org.uk/dnsmasq/doc.html;
     license = "GPL";
-    platforms = stdenv.lib.platforms.linux;
+    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
     maintainers = [ stdenv.lib.maintainers.eelco ];
   };
 }
