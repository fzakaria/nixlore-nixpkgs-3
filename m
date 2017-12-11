From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] arm-trusted-firmware: hardeningDisable stackprotector only.
Date: Mon, 11 Dec 2017 02:14:32 +0000
Message-ID: <32553.patch.e7225c3102a1@nixpkgs.nixlore.dev>
In-Reply-To: <32553@nixpkgs.nixlore.dev>
References: <32553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32553/commits/e7225c3102a122a0fc689f05008956e66823990e
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/arm-trusted-firmware/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index 56707f926b78..5ece13b217f1 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -22,7 +22,7 @@ let
 
     name = "arm-trusted-firmware-${platform}-${version}";
 
-    hardeningDisable = [ "all" ];
+    hardeningDisable = [ "stackprotector" ];
 
     makeFlags = ["PLAT=${platform}"];
 
