From: "Craige McWhirter" <craige@mcwhirter.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: improve identMap description
Date: Thu, 05 Sep 2019 01:50:58 +0000
Message-ID: <68125.patch.b4a0dfc670ec@nixpkgs.nixlore.dev>
In-Reply-To: <68125@nixpkgs.nixlore.dev>
References: <68125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68125/commits/b4a0dfc670ec752aaa666b7d26ffcc91394c2198
X-GitHub-Login: craigem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch provides example usage for identMap based upon PostrgeSQL documentation

@thoughtpolice
---
 nixos/modules/services/databases/postgresql.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 10250bb5193a..1ed4d3290ced 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -81,6 +81,10 @@ in
         default = "";
         description = ''
           Defines the mapping from system users to database users.
+
+          The general form is:
+
+          map-name system-username database-username
         '';
       };
 
