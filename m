From: "Malcolm Matalka" <malcolm.matalka@klarna.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Support installing findlib
Date: Fri, 16 Nov 2012 12:42:42 +0000
Message-ID: <187.patch.5ff6be922416@nixpkgs.nixlore.dev>
In-Reply-To: <187@nixpkgs.nixlore.dev>
References: <187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187/commits/5ff6be922416a738eed6480c24c75309fdb07ef3
X-GitHub-Login: orbitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/findlib/default.nix           | 1 -
 pkgs/development/tools/ocaml/findlib/install_topfind.patch | 4 ++--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ocaml/findlib/default.nix b/pkgs/development/tools/ocaml/findlib/default.nix
index 0291e47f6127..aee0040f8159 100644
--- a/pkgs/development/tools/ocaml/findlib/default.nix
+++ b/pkgs/development/tools/ocaml/findlib/default.nix
@@ -15,7 +15,6 @@ stdenv.mkDerivation {
   buildInputs = [m4 ncurses ocaml];
 
   patches = [ ./ldconf.patch ./install_topfind.patch ];
-  patchFlags = "-p0";
 
   dontAddPrefix=true;
 
diff --git a/pkgs/development/tools/ocaml/findlib/install_topfind.patch b/pkgs/development/tools/ocaml/findlib/install_topfind.patch
index 03eefb54cb14..4729885bcefe 100644
--- a/pkgs/development/tools/ocaml/findlib/install_topfind.patch
+++ b/pkgs/development/tools/ocaml/findlib/install_topfind.patch
@@ -1,5 +1,5 @@
---- src/findlib/Makefile
-+++ src/findlib/Makefile
+--- findlib-1.3.3/src/findlib/Makefile
++++ findlib-1.3.3/src/findlib/Makefile
 @@ -82,7 +82,7 @@ clean:
  install: all
  	mkdir -p "$(prefix)$(OCAML_SITELIB)/$(NAME)"
