From: "Alex Berg" <chexxor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Check empty stringfor globalRedirect. It breaks RedirectPermanent.
Date: Wed, 06 Nov 2013 03:32:18 +0000
Message-ID: <1178.patch.da654ed9a0eb@nixpkgs.nixlore.dev>
In-Reply-To: <1178@nixpkgs.nixlore.dev>
References: <1178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1178/commits/da654ed9a0eb03eb4b861130ca417de80c864792
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/apache-httpd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 6836746f8297..82e8611e1d60 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -260,7 +260,7 @@ let
 
     '' else ""}
 
-    ${if cfg.globalRedirect != null then ''
+    ${if cfg.globalRedirect != null && cfg.globalRedirect != "" then ''
       RedirectPermanent / ${cfg.globalRedirect}
     '' else ""}
 
