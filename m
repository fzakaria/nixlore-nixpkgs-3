From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/mongodb: Start only on loopback interface for setup procedure
Date: Wed, 07 Mar 2018 14:49:17 +0000
Message-ID: <36421.patch.d6e28de18857@nixpkgs.nixlore.dev>
In-Reply-To: <36421@nixpkgs.nixlore.dev>
References: <36421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36421/commits/d6e28de18857fcb3908ae29bf0e599c2f42e006e
X-GitHub-Login: phile314-fh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mongodb.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/mongodb.nix b/nixos/modules/services/databases/mongodb.nix
index 7795216f05ae..4fbe887bad36 100644
--- a/nixos/modules/services/databases/mongodb.nix
+++ b/nixos/modules/services/databases/mongodb.nix
@@ -142,7 +142,7 @@ in
         };
 
         preStart = let
-          cfg_ = cfg // { enableAuth = false; };
+          cfg_ = cfg // { enableAuth = false; bind_ip = "127.0.0.1"; };
         in ''
           rm ${cfg.dbpath}/mongod.lock || true
           if ! test -e ${cfg.dbpath}; then
