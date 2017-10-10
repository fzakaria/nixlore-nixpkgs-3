From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deja-dup:add dconf dependency
Date: Tue, 10 Oct 2017 08:25:24 +0000
Message-ID: <30271.patch.907718cdd607@nixpkgs.nixlore.dev>
In-Reply-To: <30271@nixpkgs.nixlore.dev>
References: <30271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30271/commits/907718cdd6079cef569a9a4780622ad380933082
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without dconf deja-dup can only display the configuration interface,without being able to do anything with said interface
---
 pkgs/applications/backup/deja-dup/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/backup/deja-dup/default.nix b/pkgs/applications/backup/deja-dup/default.nix
index 4d3a9a385d64..01865dc4b160 100644
--- a/pkgs/applications/backup/deja-dup/default.nix
+++ b/pkgs/applications/backup/deja-dup/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
    at_spi2_core dbus gnome3.gnome_online_accounts libgpgerror
   ];
 
-  propagatedUserEnvPkgs = [ duplicity ];
+  propagatedUserEnvPkgs = [ duplicity gnome3.dconf ];
 
   postInstall = ''
     glib-compile-schemas $out/share/glib-2.0/schemas
