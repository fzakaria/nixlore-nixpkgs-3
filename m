From: "1000101" <jan.hrnko@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blockbook: Remove aarch64 from platforms
Date: Tue, 05 May 2020 16:21:49 +0000
Message-ID: <86957.patch.00b904305c0f@nixpkgs.nixlore.dev>
In-Reply-To: <86957@nixpkgs.nixlore.dev>
References: <86957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86957/commits/00b904305c0f79fdfa8affa44e9acc5c401669f0
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/blockbook/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/blockbook/default.nix b/pkgs/servers/blockbook/default.nix
index 475e60d28db3..9bc10989efdb 100644
--- a/pkgs/servers/blockbook/default.nix
+++ b/pkgs/servers/blockbook/default.nix
@@ -52,6 +52,6 @@ buildGoModule rec {
     homepage = "https://github.com/trezor/blockbook";
     license = licenses.agpl3;
     maintainers = with maintainers; [ mmahut maintainers."1000101" ];
-    platforms = platforms.all;
+    platforms = remove "aarch64-linux" platforms.unix;
   };
 }
