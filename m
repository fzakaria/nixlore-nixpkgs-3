From: "Patrick Winter" <patrick.winter@adfinis-sygroup.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] maintainer-list: add winpat
Date: Sat, 09 Feb 2019 18:42:42 +0000
Message-ID: <55488.patch.c03098d0873e@nixpkgs.nixlore.dev>
In-Reply-To: <55488@nixpkgs.nixlore.dev>
References: <55488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55488/commits/c03098d0873e57670396d2d2399dcffdf703f561
X-GitHub-Login: winpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 5 +++++
 pkgs/tools/backup/dirvish/default.nix | 1 +
 pkgs/top-level/perl-packages.nix      | 1 +
 3 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5d77f75c65c9..b0a609353ff0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4703,6 +4703,11 @@
     email = "windenntw@gmail.com";
     name = "Antonio Vargas Gonzalez";
   };
+  winpat = {
+    email = "patrickwinter@posteo.ch";
+    github = "winpat";
+    name = "Patrick Winter";
+  };
   wizeman = {
     email = "rcorreia@wizy.org";
     github = "wizeman";
diff --git a/pkgs/tools/backup/dirvish/default.nix b/pkgs/tools/backup/dirvish/default.nix
index ee5eee893f44..829dca52dfe5 100644
--- a/pkgs/tools/backup/dirvish/default.nix
+++ b/pkgs/tools/backup/dirvish/default.nix
@@ -57,5 +57,6 @@ stdenv.mkDerivation rec {
     homepage = http://dirvish.org/;
     license = stdenv.lib.licenses.osl2;
     platforms = platforms.linux;
+    maintainers = [ maintainers.winpat ];
   };
 }
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c2527f2d2469..6910f79a7fa6 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -16847,6 +16847,7 @@ let
     meta = {
       description = "A Perl module to deal with time periods";
       license = stdenv.lib.licenses.gpl1;
+      maintainers = [ maintainers.winpat ];
     };
   };
 
