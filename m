From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/modules/programs/dconf.nix
Date: Wed, 16 Jan 2019 19:08:33 +0000
Message-ID: <54083.patch.ab982ef4b19e@nixpkgs.nixlore.dev>
In-Reply-To: <54083@nixpkgs.nixlore.dev>
References: <54083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54083/commits/ab982ef4b19ef926134e9a62dd27075533ffeadb
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: hedning <torhedinbronner@gmail.com>
---
 nixos/modules/programs/dconf.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
index 1ce06b2da753..3210f9c81d23 100644
--- a/nixos/modules/programs/dconf.nix
+++ b/nixos/modules/programs/dconf.nix
@@ -39,7 +39,7 @@ in
 
         # symlink any schema files to the standard schema directory
         for d in $out/share/gsettings-schemas/*; do
-          # Force symlink, in case there's duplicates
+          # Force symlink, in case there are duplicates
           ln -fs $d/glib-2.0/schemas/*.xml $out/share/glib-2.0/schemas
         done
 
