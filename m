From: "Kyle Sferrazza" <kyle.sferrazza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ipscan: fix platforms
Date: Mon, 25 Nov 2019 22:21:18 +0000
Message-ID: <74209.patch.5be34790f5f9@nixpkgs.nixlore.dev>
In-Reply-To: <74209@nixpkgs.nixlore.dev>
References: <74209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74209/commits/5be34790f5f9766784250ba5b6e635a2c6ff6586
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ipscan/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/ipscan/default.nix b/pkgs/tools/security/ipscan/default.nix
index 9cbe6bbe3c5c..40546b6f1c33 100644
--- a/pkgs/tools/security/ipscan/default.nix
+++ b/pkgs/tools/security/ipscan/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     description = "Fast and friendly network scanner";
     homepage = https://angryip.org;
     license = licenses.gpl2;
-    platforms = platforms.linux;
+    platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ kylesferrazza ];
   };
 }
