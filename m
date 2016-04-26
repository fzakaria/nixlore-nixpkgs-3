From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] Shorten attr path
Date: Tue, 26 Apr 2016 09:01:28 +0000
Message-ID: <14995.patch.b6488f939a45@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/b6488f939a45044aac5aae02161d4feee7798c8e
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/roles/postgresql93.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/flyingcircus/roles/postgresql93.nix b/nixos/modules/flyingcircus/roles/postgresql93.nix
index a3ea4e56d054..2d25faa4d58a 100644
--- a/nixos/modules/flyingcircus/roles/postgresql93.nix
+++ b/nixos/modules/flyingcircus/roles/postgresql93.nix
@@ -69,7 +69,7 @@ in
 
   };
 
-  config = mkIf config.flyingcircus.roles.postgresql93.enable {
+  config = mkIf cfg.roles.postgresql93.enable {
 
     services.postgresql.enable = true;
     services.postgresql.package = pkgs.postgresql93;
