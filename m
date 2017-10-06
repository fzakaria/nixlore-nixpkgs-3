From: "David Johnson" <djohnson.m@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oauth2_proxy: default address updated
Date: Fri, 06 Oct 2017 23:54:11 +0000
Message-ID: <30173.patch.5b530d456815@nixpkgs.nixlore.dev>
In-Reply-To: <30173@nixpkgs.nixlore.dev>
References: <30173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30173/commits/5b530d4568158d9ac99ad70cd9684d7f263a6e13
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go will fail to parse this otherwise.
https://github.com/golang/go/issues/19297
---
 nixos/modules/services/security/oauth2_proxy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/oauth2_proxy.nix b/nixos/modules/services/security/oauth2_proxy.nix
index 3e5087766b1c..ef48d52e7a94 100644
--- a/nixos/modules/services/security/oauth2_proxy.nix
+++ b/nixos/modules/services/security/oauth2_proxy.nix
@@ -385,7 +385,7 @@ in
 
     httpAddress = mkOption {
       type = types.str;
-      default = "127.0.0.1:4180";
+      default = "http://127.0.0.1:4180";
       description = ''
         HTTPS listening address.  This module does not expose the port by
         default. If you want this URL to be accessible to other machines, please
