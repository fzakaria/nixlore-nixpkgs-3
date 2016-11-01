From: "Dan Peebles" <pumpkin@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] db44: remove outdated version
Date: Tue, 01 Nov 2016 03:31:00 +0000
Message-ID: <20046.patch.e41d2a83063e@nixpkgs.nixlore.dev>
In-Reply-To: <20046@nixpkgs.nixlore.dev>
References: <20046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20046/commits/e41d2a83063eb634bb06cd346ffd38c7e73be821
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/db/db-4.4.nix | 9 ---------
 pkgs/top-level/all-packages.nix          | 1 -
 2 files changed, 10 deletions(-)
 delete mode 100644 pkgs/development/libraries/db/db-4.4.nix

diff --git a/pkgs/development/libraries/db/db-4.4.nix b/pkgs/development/libraries/db/db-4.4.nix
deleted file mode 100644
index 00875d73f418..000000000000
--- a/pkgs/development/libraries/db/db-4.4.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{ stdenv, fetchurl, ... } @ args:
-
-import ./generic.nix (args // rec {
-  version = "4.4.20";
-  extraPatches = [ ./cygwin-4.4.patch ];
-  sha256 = "0y9vsq8dkarx1mhhip1vaciz6imbbyv37c1dm8b20l7p064bg2i9";
-  branch = "4.4";
-  drvArgs = { hardeningDisable = [ "format" ]; };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9583121c019a..2e259f1b4c6d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6712,7 +6712,6 @@ in
   # bsd-like license
   db = db5;
   db4 = db48;
-  db44 = callPackage ../development/libraries/db/db-4.4.nix { };
   db45 = callPackage ../development/libraries/db/db-4.5.nix { };
   db47 = callPackage ../development/libraries/db/db-4.7.nix { };
   db48 = callPackage ../development/libraries/db/db-4.8.nix { };
