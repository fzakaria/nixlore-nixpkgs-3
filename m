From: "edude03" <edude03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cfssl: allow building on all platforms
Date: Tue, 09 Oct 2018 06:42:31 +0000
Message-ID: <48093.patch.bb2e3e2c21af@nixpkgs.nixlore.dev>
In-Reply-To: <48093@nixpkgs.nixlore.dev>
References: <48093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48093/commits/bb2e3e2c21af3df3e0e880366505984d2f94a366
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cfssl/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/security/cfssl/default.nix b/pkgs/tools/security/cfssl/default.nix
index 2391ea1b859b..75d5830b3b64 100644
--- a/pkgs/tools/security/cfssl/default.nix
+++ b/pkgs/tools/security/cfssl/default.nix
@@ -27,7 +27,6 @@ buildGoPackage rec {
   meta = with stdenv.lib; {
     homepage = https://cfssl.org/;
     description = "Cloudflare's PKI and TLS toolkit";
-    platforms = platforms.linux;
     license = licenses.bsd2;
     maintainers = with maintainers; [ mbrgm ];
   };
