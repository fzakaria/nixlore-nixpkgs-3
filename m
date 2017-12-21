From: "Markus Kowalewski" <markus.kowalewski.uu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] faad2: fixed hdc patch expression
Date: Thu, 21 Dec 2017 08:25:06 +0000
Message-ID: <32926.patch.31438fdb2605@nixpkgs.nixlore.dev>
In-Reply-To: <32926@nixpkgs.nixlore.dev>
References: <32926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32926/commits/31438fdb2605bf6fb06269b3a99a69e8fa38d765
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/faad2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/faad2/default.nix b/pkgs/development/libraries/faad2/default.nix
index 4f7ecc279637..3fe91d84bb90 100644
--- a/pkgs/development/libraries/faad2/default.nix
+++ b/pkgs/development/libraries/faad2/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     sha256 = "1db37ydb6mxhshbayvirm5vz6j361bjim4nkpwjyhmy4ddfinmhl";
   };
 
-  patches = [ optional hdcSupport ./faad2-hdc-support.patch ];
+  patches = optional hdcSupport ./faad2-hdc-support.patch;
 
   configureFlags = []
     ++ optional drmSupport "--with-drm"
