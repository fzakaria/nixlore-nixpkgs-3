From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] postgresql: always create the bin directory in the postgresql-and-plugins derivation
Date: Thu, 02 Aug 2018 19:34:43 +0000
Message-ID: <44379.patch.062d8e9d8f66@nixpkgs.nixlore.dev>
In-Reply-To: <44379@nixpkgs.nixlore.dev>
References: <44379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44379/commits/062d8e9d8f66a677ef83766f71d75d260ee718ec
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed because some PostgreSQL plugins don't have a bin
directory. If only these plugins are listed in cfg.extraPlugins
buildEnv will turn $out/bin into a symbolic link to ${pg}/bin. Lateron
we try to rm $out/bin/{pg_config,postgres,pg_ctl} which will then fail
because $out/bin will be read-only.
---
 nixos/modules/services/databases/postgresql.nix | 4 ++++
 pkgs/servers/sql/postgresql/pgjwt/default.nix   | 1 -
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 18fd9df0f652..f45d2d54721f 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -24,6 +24,10 @@ let
         # configured package. Note that this does require every plugin to have
         # postgresql in its arguments but every plugin already needs this.
         map (plugin: plugin.override { postgresql = pg; }) cfg.extraPlugins;
+      # We include /bin to ensure the $out/bin directory is created which is
+      # needed because we'll be removing files from that directory in postBuild
+      # below.
+      pathsToLink = ["/" "/bin"];
       buildInputs = [ pkgs.makeWrapper ];
       postBuild =
         ''
diff --git a/pkgs/servers/sql/postgresql/pgjwt/default.nix b/pkgs/servers/sql/postgresql/pgjwt/default.nix
index 077daa5fe180..0f5f22aa40c1 100644
--- a/pkgs/servers/sql/postgresql/pgjwt/default.nix
+++ b/pkgs/servers/sql/postgresql/pgjwt/default.nix
@@ -10,7 +10,6 @@ stdenv.mkDerivation rec {
   };
   buildInputs = [ postgresql ];
   installPhase = ''
-    mkdir -p $out/bin  # current postgresql extension mechanism in nixos requires bin directory
     mkdir -p $out/share/extension
     cp pg*sql *.control $out/share/extension
   '';
