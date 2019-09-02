From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeFontsCache: Fix cross-compiling, missing fc-cache
Date: Mon, 02 Sep 2019 04:29:21 +0000
Message-ID: <67916.patch.37aa69c76bdf@nixpkgs.nixlore.dev>
In-Reply-To: <67916@nixpkgs.nixlore.dev>
References: <67916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67916/commits/37aa69c76bdf68562488cf29431ce50d919f2c94
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes missing fc-cache binary from make-fonts-cache.nix build:
```
builder for '/nix/store/az48nr8gdqrw3fliddmi82ghj2ljxrj4-fc-cache.drv' failed with exit code 127; last 1 log lines:
  /nix/store/p3z1lgsi7xymvl7akg531ikwiisqs4x5-stdenv-linux/setup: line 1299: fc-cache: command not found
cannot build derivation '/nix/store/swaxvjsf8h0rsmm9kigp6j3f5q5h4nvg-fc-00-nixos-cache.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wiaiv0pq7w1xm2i2fqp2ngd1ljb4n6n9-fontconfig-conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4zhiwpiyccs0rs26bs3q0w8fwaxrrgw0-fontconfig-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xhvljdp9b00fbkapx6cbfs4sjdh49qwv-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w63q0n0vh7vkdfrjmhb41qy1alx7qa8s-nixos-system-nixos-19.09.git.c814289.drv': 1 dependencies couldn't be built
```
---
 pkgs/development/libraries/fontconfig/make-fonts-cache.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/fontconfig/make-fonts-cache.nix b/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
index 2ee0af8cfc13..6b371ef195ca 100644
--- a/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
+++ b/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
@@ -13,6 +13,7 @@ runCommand "fc-cache"
   }
   ''
     export FONTCONFIG_FILE=$(pwd)/fonts.conf
+    export PATH=$PATH:${fontconfig}/bin
 
     cat > fonts.conf << EOF
     <?xml version='1.0'?>
