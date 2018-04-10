From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/61] postgresqlPackages: add .man to all withPackage/NixOS configurations
Date: Tue, 10 Apr 2018 18:24:28 +0000
Message-ID: <38698.patch.8a0deebc63a0@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698/commits/8a0deebc63a053fa3991ebe02c1edc64cca5e377
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, features like 'man psql' don't work, which is weird for a
machine that has PostgreSQL running as a service.

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/servers/sql/postgresql/packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/packages.nix b/pkgs/servers/sql/postgresql/packages.nix
index 431840c69c5e..40718ee64f74 100644
--- a/pkgs/servers/sql/postgresql/packages.nix
+++ b/pkgs/servers/sql/postgresql/packages.nix
@@ -14,7 +14,9 @@ let
     then postgresql
     else pkgs.buildEnv {
       name = "postgresql-and-plugins-${postgresql.version}";
-      paths = [ postgresql postgresql.lib ] ++ plugins;
+      # Make sure we include .man so that manual pages work for the user in their
+      # environment
+      paths = [ postgresql postgresql.lib postgresql.man ] ++ plugins;
 
       # We include /bin to ensure the $out/bin directory is created, which is
       # needed because we'll be removing the files from that directory in postBuild
