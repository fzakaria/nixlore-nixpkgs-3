From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups service: fix printing for chrome
Date: Mon, 19 Feb 2018 16:40:12 +0000
Message-ID: <35190.patch.7e6ac06969f7@nixpkgs.nixlore.dev>
In-Reply-To: <35190@nixpkgs.nixlore.dev>
References: <35190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35190/commits/7e6ac06969f7abd5470b5ce0f760a3f5cb2ad8c1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/printing/cupsd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index 4c7f58d1d8bc..51ae989b82f5 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -74,6 +74,7 @@ let
       Listen ${addr}
     '') cfg.listenAddresses}
     Listen /var/run/cups/cups.sock
+    Listen /var/run/cups.sock
 
     SetEnv PATH /var/lib/cups/path/lib/cups/filter:/var/lib/cups/path/bin
 
