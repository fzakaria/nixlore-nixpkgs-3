From: "Dan Peebles" <pumpkin@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] db45: remove outdated version
Date: Tue, 01 Nov 2016 03:31:01 +0000
Message-ID: <20046.patch.89915f820620@nixpkgs.nixlore.dev>
In-Reply-To: <20046@nixpkgs.nixlore.dev>
References: <20046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20046/commits/89915f82062085585b04f23ccc7edf94bf30b6a4
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/db/db-4.5.nix | 9 ---------
 pkgs/misc/my-env/default.nix             | 2 +-
 pkgs/top-level/all-packages.nix          | 1 -
 3 files changed, 1 insertion(+), 11 deletions(-)
 delete mode 100644 pkgs/development/libraries/db/db-4.5.nix

diff --git a/pkgs/development/libraries/db/db-4.5.nix b/pkgs/development/libraries/db/db-4.5.nix
deleted file mode 100644
index 84b5ea67420a..000000000000
--- a/pkgs/development/libraries/db/db-4.5.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{ stdenv, fetchurl, ... } @ args:
-
-import ./generic.nix (args // rec {
-  version = "4.5.20";
-  extraPatches = [ ./cygwin-4.5.patch ./register-race-fix.patch ];
-  sha256 = "0bd81k0qv5i8w5gbddrvld45xi9k1gvmcrfm0393v0lrm37dab7m";
-  branch = "4.5";
-  drvArgs = { hardeningDisable = [ "format" ]; };
-})
diff --git a/pkgs/misc/my-env/default.nix b/pkgs/misc/my-env/default.nix
index 5e94f6f7771c..ffdaf3949aea 100644
--- a/pkgs/misc/my-env/default.nix
+++ b/pkgs/misc/my-env/default.nix
@@ -41,7 +41,7 @@
       # this is the example we will be using
       nixEnv = complicatedMyEnv {
         name = "nix";
-        buildInputs = [ libtool stdenv perl curl bzip2 openssl db45 autoconf automake zlib ];
+        buildInputs = [ libtool stdenv perl curl bzip2 openssl db5 autoconf automake zlib ];
       };
     };
   }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e259f1b4c6d..b84d70e7889f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6712,7 +6712,6 @@ in
   # bsd-like license
   db = db5;
   db4 = db48;
-  db45 = callPackage ../development/libraries/db/db-4.5.nix { };
   db47 = callPackage ../development/libraries/db/db-4.7.nix { };
   db48 = callPackage ../development/libraries/db/db-4.8.nix { };
   db5 = db53;
