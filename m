From: "Nathan Smyth" <nathan.smyth@mongodb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/24] feat: Attempt to fix 3_4
Date: Tue, 25 Feb 2020 14:34:41 +0000
Message-ID: <81027.patch.7a765482f1b6@nixpkgs.nixlore.dev>
In-Reply-To: <81027@nixpkgs.nixlore.dev>
References: <81027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81027/commits/7a765482f1b6bc01db627e71b074e702d9b2d0bf
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/mongodb/v3_4.nix | 4 +++-
 pkgs/servers/nosql/mongodb/v3_6.nix | 4 +++-
 pkgs/servers/nosql/mongodb/v4_0.nix | 4 +++-
 pkgs/top-level/all-packages.nix     | 1 +
 4 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nosql/mongodb/v3_4.nix b/pkgs/servers/nosql/mongodb/v3_4.nix
index 113fa0680c3b..e3d58ac70a38 100644
--- a/pkgs/servers/nosql/mongodb/v3_4.nix
+++ b/pkgs/servers/nosql/mongodb/v3_4.nix
@@ -1,9 +1,11 @@
-{ stdenv, callPackage, lib, sasl, boost, Security, CoreFoundation, cctools }:
+{ stdenv, callPackage, lib, sasl, boost, openssl, Security, CoreFoundation, cctools }:
 
 let
   buildMongoDB = callPackage ./mongodb.nix {
     inherit sasl;
     inherit boost;
+    inherit openssl;
+
     inherit Security;
     inherit CoreFoundation;
     inherit cctools;
diff --git a/pkgs/servers/nosql/mongodb/v3_6.nix b/pkgs/servers/nosql/mongodb/v3_6.nix
index 68f83631c801..963f5fbc0347 100644
--- a/pkgs/servers/nosql/mongodb/v3_6.nix
+++ b/pkgs/servers/nosql/mongodb/v3_6.nix
@@ -1,9 +1,11 @@
-{ stdenv, callPackage, lib, sasl, boost, Security, CoreFoundation, cctools }:
+{ stdenv, callPackage, lib, sasl, boost, openssl, Security, CoreFoundation, cctools }:
 
 let
   buildMongoDB = callPackage ./mongodb.nix {
     inherit sasl;
     inherit boost;
+    inherit openssl;
+
     inherit Security;
     inherit CoreFoundation;
     inherit cctools;
diff --git a/pkgs/servers/nosql/mongodb/v4_0.nix b/pkgs/servers/nosql/mongodb/v4_0.nix
index 51ce1e25062d..9f9179aa343e 100644
--- a/pkgs/servers/nosql/mongodb/v4_0.nix
+++ b/pkgs/servers/nosql/mongodb/v4_0.nix
@@ -1,9 +1,11 @@
-{ stdenv, callPackage, lib, sasl, boost, Security, CoreFoundation, cctools }:
+{ stdenv, callPackage, lib, sasl, boost, openssl, Security, CoreFoundation, cctools }:
 
 let
   buildMongoDB = callPackage ./mongodb.nix {
     inherit sasl;
     inherit boost;
+    inherit openssl;
+
     inherit Security;
     inherit CoreFoundation;
     inherit cctools;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 13d8b27eedd2..1acabd20fa03 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15614,6 +15614,7 @@ in
   mongodb-3_4 = callPackage ../servers/nosql/mongodb/v3_4.nix {
     sasl = cyrus_sasl;
     boost = boost160;
+    openssl = openssl_1_0_2;
     inherit (darwin) cctools;
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
