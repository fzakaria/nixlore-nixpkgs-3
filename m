From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/heapster: fix username
Date: Mon, 10 Feb 2020 16:59:11 +0000
Message-ID: <79747.patch.17c72ef75f64@nixpkgs.nixlore.dev>
In-Reply-To: <79747@nixpkgs.nixlore.dev>
References: <79747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79747/commits/17c72ef75f64628f57667a7fd032e42510d2beea
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken in 1d61efb7f177f7b70c467ab4940fde0a3481d4dc.
---
 nixos/modules/services/monitoring/heapster.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/heapster.nix b/nixos/modules/services/monitoring/heapster.nix
index 585632943fdc..0a9dfa12eaa5 100644
--- a/nixos/modules/services/monitoring/heapster.nix
+++ b/nixos/modules/services/monitoring/heapster.nix
@@ -49,7 +49,7 @@ in {
       };
     };
 
-    users.users.heapsterrs = {
+    users.users.heapster = {
       uid = config.ids.uids.heapster;
       description = "Heapster user";
     };
