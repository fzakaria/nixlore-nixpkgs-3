From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elvish: remove unnecessary deps.nix
Date: Wed, 05 Jul 2017 20:42:18 +0000
Message-ID: <27158.patch.9728c26d28a8@nixpkgs.nixlore.dev>
In-Reply-To: <27158@nixpkgs.nixlore.dev>
References: <27158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27158/commits/9728c26d28a8ff7f950e66cf8a07118574dc8023
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fully vendorized now
---
 pkgs/shells/elvish/default.nix |  2 --
 pkgs/shells/elvish/deps.nix    | 20 --------------------
 2 files changed, 22 deletions(-)
 delete mode 100644 pkgs/shells/elvish/deps.nix

diff --git a/pkgs/shells/elvish/default.nix b/pkgs/shells/elvish/default.nix
index ee0de492926f..1d1dddd0c2a0 100644
--- a/pkgs/shells/elvish/default.nix
+++ b/pkgs/shells/elvish/default.nix
@@ -13,8 +13,6 @@ buildGoPackage rec {
     sha256 = "0alsv04iihrk1nffp6fmyzxid26dqhg1k45957c2ymyzyq9cglxj";
   };
 
-  goDeps = ./deps.nix;
-
   meta = with stdenv.lib; {
     description = "A friendly and expressive Unix shell";
     homepage = https://github.com/elves/elvish;
diff --git a/pkgs/shells/elvish/deps.nix b/pkgs/shells/elvish/deps.nix
deleted file mode 100644
index cff60bad0a9b..000000000000
--- a/pkgs/shells/elvish/deps.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-[
-  {
-    goPackagePath = "github.com/elves/getopt";
-    fetch = {
-      type = "git";
-      url = "https://github.com/elves/getopt";
-      rev = "f91a7bf920995832d55a1182f26657bc975b9c24";
-      sha256 = "0wz5dz0iq1b1c2w30mmcgll9xidsrnlvs2906jw9szy0h67310za";
-    };
-  }
-  {
-    goPackagePath = "github.com/mattn/go-sqlite3";
-    fetch = {
-      type = "git";
-      url = "https://github.com/mattn/go-sqlite3";
-      rev = "b4142c444a8941d0d92b0b7103a24df9cd815e42";
-      sha256 = "0xq2y4am8dz9w9aaq24s1npg1sn8pf2gn4nki73ylz2fpjwq9vla";
-    };
-  }
-]
