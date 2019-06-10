From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update nixos/modules/services/networking/networkmanager.nix
Date: Mon, 10 Jun 2019 16:10:26 +0000
Message-ID: <62956.patch.48b3e7053424@nixpkgs.nixlore.dev>
In-Reply-To: <62956@nixpkgs.nixlore.dev>
References: <62956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62956/commits/48b3e7053424f6af56c44b72fe87bb776e69f1bf
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: worldofpeace <worldofpeace@protonmail.ch>
---
 nixos/modules/services/networking/networkmanager.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 76fdcd08d8ab..b5ee7c470e32 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -70,7 +70,7 @@ let
   overrideNameserversScript = pkgs.writeScript "02overridedns" ''
     #!/bin/sh
     PATH=${with pkgs; makeBinPath [ gnused gnugrep coreutils ]}
-    tmp=`mktemp`
+    tmp=$(mktemp)
     sed '/nameserver /d' /etc/resolv.conf > $tmp
     grep 'nameserver ' /etc/resolv.conf | \
       grep -vf ${ns (cfg.appendNameservers ++ cfg.insertNameservers)} > $tmp.ns
