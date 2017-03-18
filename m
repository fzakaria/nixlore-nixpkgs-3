From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] Web interface starts up!
Date: Sat, 18 Mar 2017 12:10:10 +0000
Message-ID: <24008.patch.588c7738807f@nixpkgs.nixlore.dev>
In-Reply-To: <24008@nixpkgs.nixlore.dev>
References: <24008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24008/commits/588c7738807f8db2916c8cc7c3a811c529139b34
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/slimserver/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/slimserver/default.nix b/pkgs/servers/slimserver/default.nix
index 5a3d7d3fb133..8f11fe0afca0 100644
--- a/pkgs/servers/slimserver/default.nix
+++ b/pkgs/servers/slimserver/default.nix
@@ -47,6 +47,7 @@ buildPerlPackage rec {
     perlPackages.NetHTTP
     perlPackages.ProcBackground
     perlPackages.SubName
+    perlPackages.TemplateToolkit
     perlPackages.TextUnidecode
     perlPackages.TieCacheLRU
     perlPackages.TieCacheLRUExpires
@@ -63,7 +64,7 @@ buildPerlPackage rec {
 
   prePatch = ''
     mkdir CPAN_used
-    mv CPAN/DBIx CPAN/SQL CPAN/Template* CPAN_used
+    mv CPAN/DBIx CPAN/SQL CPAN_used
     rm -rf CPAN
     rm -rf Bin
     touch Makefile.PL
