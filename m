From: "Georges Dubus" <georges.dubus@compiletoi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Moved myhostname before dns in nsswitch
Date: Tue, 27 Jan 2015 12:41:56 +0000
Message-ID: <6004.patch.6086b8a32230@nixpkgs.nixlore.dev>
In-Reply-To: <6004@nixpkgs.nixlore.dev>
References: <6004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6004/commits/6086b8a3223002f8cc1260728325b28a586f0fad
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nsswitch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
index 549e731f3b08..1bb7b0a3b253 100644
--- a/nixos/modules/config/nsswitch.nix
+++ b/nixos/modules/config/nsswitch.nix
@@ -43,7 +43,7 @@ in
         passwd:    files ldap
         group:     files ldap
         shadow:    files ldap
-        hosts:     files ${optionalString nssmdns "mdns_minimal [NOTFOUND=return]"} dns ${optionalString nssmdns "mdns"} ${optionalString nsswins "wins"} myhostname mymachines
+        hosts:     files ${optionalString nssmdns "mdns_minimal [NOTFOUND=return]"} myhostname mymachines dns ${optionalString nssmdns "mdns"} ${optionalString nsswins "wins"}
         networks:  files dns
         ethers:    files
         services:  files
