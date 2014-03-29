From: "Vladimir Kirillov" <proger@wilab.org.ua>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: PermissionsStartOnly should be false so pre/post scripts don't fail
Date: Sat, 29 Mar 2014 11:35:12 +0000
Message-ID: <2057.patch.f00dcd496927@nixpkgs.nixlore.dev>
In-Reply-To: <2057@nixpkgs.nixlore.dev>
References: <2057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2057/commits/f00dcd496927e823322c881fd12a0ace391f353e
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgresql.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index a83b1a110fed..0ae4ad5dbd06 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -210,7 +210,7 @@ in
           { ExecStart = "@${postgresql}/bin/postgres postgres ${toString flags}";
             User = "postgres";
             Group = "postgres";
-            PermissionsStartOnly = true;
+            PermissionsStartOnly = false;
 
             # Shut down Postgres using SIGINT ("Fast Shutdown mode").  See
             # http://www.postgresql.org/docs/current/static/server-shutdown.html
