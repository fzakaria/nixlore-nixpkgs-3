From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] postgresql: override every plugin with the configured postgresql package
Date: Thu, 02 Aug 2018 19:34:42 +0000
Message-ID: <44379.patch.e0c8246170e5@nixpkgs.nixlore.dev>
In-Reply-To: <44379@nixpkgs.nixlore.dev>
References: <44379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44379/commits/e0c8246170e5cbde37b23bc9557c11970e729ffa
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PostgreSQL plugins need to link with the configured version of the
postgresql package otherwise the server will crash with an error like:

  FATAL:  incompatible library
    "/nix/store/...-postgresql-and-plugins-10.4/lib/pg_journal.so":
    version mismatch
  DETAIL:  Server is version 10, library is version 9.6.

To fix this we'll override every plugin by setting postgresql to the
configured package. Note that this does require every plugin to have
postgresql in its arguments but every plugin already needs this.
---
 nixos/modules/services/databases/postgresql.nix | 14 +++++++++++++-
 pkgs/servers/sql/postgresql/pgjwt/default.nix   |  4 ++--
 2 files changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index f59fb1c81772..18fd9df0f652 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -11,7 +11,19 @@ let
     if cfg.extraPlugins == [] then pg
     else pkgs.buildEnv {
       name = "postgresql-and-plugins-${(builtins.parseDrvName pg.name).version}";
-      paths = [ pg pg.lib ] ++ cfg.extraPlugins;
+      paths = [ pg pg.lib ] ++
+        # Plugins need to link with the configured version of postgresql
+        # otherwise the server will crash with an error like:
+        #
+        #   FATAL:  incompatible library
+        #     "/nix/store/...-postgresql-and-plugins-10.4/lib/pg_journal.so":
+        #     version mismatch
+        #   DETAIL:  Server is version 10, library is version 9.6.
+        #
+        # To fix this we'll override every plugin by setting postgresql to the
+        # configured package. Note that this does require every plugin to have
+        # postgresql in its arguments but every plugin already needs this.
+        map (plugin: plugin.override { postgresql = pg; }) cfg.extraPlugins;
       buildInputs = [ pkgs.makeWrapper ];
       postBuild =
         ''
diff --git a/pkgs/servers/sql/postgresql/pgjwt/default.nix b/pkgs/servers/sql/postgresql/pgjwt/default.nix
index 3e01d9bfe2ca..077daa5fe180 100644
--- a/pkgs/servers/sql/postgresql/pgjwt/default.nix
+++ b/pkgs/servers/sql/postgresql/pgjwt/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub }:
+{ stdenv, fetchFromGitHub, postgresql }:
 stdenv.mkDerivation rec {
   name = "pgjwt-${version}";
   version = "unstable-2017-04-24";
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     rev = "546a2911027b716586e241be7fd4c6f1785237cd";
     sha256 = "1riz0xvwb6y02j0fljbr9hcbqb2jqs4njlivmavy9ysbcrrv1vrf";
   };
-  dontBuild = true;
+  buildInputs = [ postgresql ];
   installPhase = ''
     mkdir -p $out/bin  # current postgresql extension mechanism in nixos requires bin directory
     mkdir -p $out/share/extension
