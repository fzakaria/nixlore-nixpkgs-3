From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libctemplate: remove 2.2
Date: Mon, 04 Sep 2017 13:16:07 +0000
Message-ID: <28971.patch.896f0daa1a0e@nixpkgs.nixlore.dev>
In-Reply-To: <28971@nixpkgs.nixlore.dev>
References: <28971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28971/commits/896f0daa1a0ebdd70367aa08a64aeeeb6dea20dd
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libctemplate/2.2.nix            | 23 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 25 deletions(-)
 delete mode 100644 pkgs/development/libraries/libctemplate/2.2.nix

diff --git a/pkgs/development/libraries/libctemplate/2.2.nix b/pkgs/development/libraries/libctemplate/2.2.nix
deleted file mode 100644
index 7440039eec9a..000000000000
--- a/pkgs/development/libraries/libctemplate/2.2.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ stdenv, fetchurl }:
-
-stdenv.mkDerivation rec {
-  pname = "ctemplate";
-  version = "2.2";
-  name = "${pname}-${version}";
-
-  src = fetchurl {
-    url = "http://ctemplate.googlecode.com/files/${name}.tar.gz";
-    sha256 = "0vv8gvyndppm9m5s1i5k0jvwcz41l1vfgg04r7nssdpzyz0cpwq4";
-  };
-
-  meta = {
-    description = "A simple but powerful template language for C++";
-    longDescription = ''
-      CTemplate is a simple but powerful template language for C++. It
-      emphasizes separating logic from presentation: it is impossible to
-      embed application logic in this template language.  '';
-    homepage = http://code.google.com/p/google-ctemplate/;
-    license = "bsd";
-    platforms = stdenv.lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2f342294929..59ccf90324c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8702,8 +8702,6 @@ with pkgs;
 
   libctemplate = callPackage ../development/libraries/libctemplate { };
 
-  libctemplate_2_2 = callPackage ../development/libraries/libctemplate/2.2.nix { };
-
   libcouchbase = callPackage ../development/libraries/libcouchbase { };
 
   libcue = callPackage ../development/libraries/libcue { };
