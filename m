From: "Jean-Pierre PRUNARET" <jean-pierre+git@prunetwork.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl::List-Compare: 0.39 -> 0.53
Date: Sat, 28 Jan 2017 17:54:23 +0000
Message-ID: <22234.patch.794ee6d5bbe3@nixpkgs.nixlore.dev>
In-Reply-To: <22234@nixpkgs.nixlore.dev>
References: <22234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22234/commits/794ee6d5bbe3e142310562cd3e6b8020d979d475
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* previous name `List-Compare-1.18` linked to 0.39.tar.gz
---
 pkgs/top-level/perl-packages.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 9d8bf6930782..875dd89c3f9a 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -386,11 +386,13 @@ let self = _self // overrides; _self = with self; {
     buildInputs = [ TestNoWarnings Moo TypeTiny ];
   };
 
-  ListCompare = buildPerlPackage {
-    name = "List-Compare-1.18";
+  ListCompare = buildPerlPackage rec {
+    # http://search.cpan.org/~jkeenan/ -> List-Compare lastest version
+    # https://github.com/jkeenan/list-compare
+    name = "List-Compare-0.53";
     src = fetchurl {
-      url = mirror://cpan/authors/id/J/JK/JKEENAN/List-Compare-0.39.tar.gz;
-      sha256 = "1v4gn176faanzf1kr9axdp1220da7nkvz0d66mnk34nd0skjjxcl";
+      url = "mirror://cpan/authors/id/J/JK/JKEENAN/${name}.tar.gz";
+      sha256 = "0l451yqhx1hlm7f2c3bjsl3n8w6l1jngrxzyfm2d8d9iggv4zgzx";
     };
   };
 
