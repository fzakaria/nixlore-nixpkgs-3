From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] minio: use go 1.10
Date: Sat, 16 Jun 2018 12:54:44 +0000
Message-ID: <42101.patch.03b44ad3ed96@nixpkgs.nixlore.dev>
In-Reply-To: <42101@nixpkgs.nixlore.dev>
References: <42101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42101/commits/03b44ad3ed96c5cb20e5ca7dd2b55edd21846fb9
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/minio/default.nix  | 4 ++--
 pkgs/top-level/all-packages.nix | 4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
index 7f590461d9de..f574086f9281 100644
--- a/pkgs/servers/minio/default.nix
+++ b/pkgs/servers/minio/default.nix
@@ -1,6 +1,6 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGo110Package, fetchFromGitHub }:
 
-buildGoPackage rec {
+buildGo110Package rec {
   name = "minio-${version}";
 
   version = "2018-05-11T00-29-24Z";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54a439a6942e..74bf7017fd94 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12050,6 +12050,10 @@ with pkgs;
     go = go_1_9;
   };
 
+  buildGo110Package = callPackage ../development/go-modules/generic {
+    go = go_1_10;
+  };
+
   buildGoPackage = buildGo19Package;
 
   go2nix = callPackage ../development/tools/go2nix { };
