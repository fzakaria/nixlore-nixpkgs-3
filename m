From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] surrealdb-rocksdb: drop package
Date: Tue, 29 Dec 2026 21:33:19 +0000
Message-ID: <609135.patch.e11ee610f4b8@nixpkgs.nixlore.dev>
In-Reply-To: <609135@nixpkgs.nixlore.dev>
References: <609135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609135/commits/e11ee610f4b8dbe601c89b4c5430f5100e9c383a
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* custom rocksdb package no longer needed
---
 pkgs/by-name/su/surrealdb-rocksdb/package.nix | 16 ----------------
 1 file changed, 16 deletions(-)
 delete mode 100644 pkgs/by-name/su/surrealdb-rocksdb/package.nix

diff --git a/pkgs/by-name/su/surrealdb-rocksdb/package.nix b/pkgs/by-name/su/surrealdb-rocksdb/package.nix
deleted file mode 100644
index 3d94896ceef9..000000000000
--- a/pkgs/by-name/su/surrealdb-rocksdb/package.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{
-  rocksdb,
-  fetchFromGitHub,
-  ...
-}@args:
-
-(rocksdb.override (builtins.removeAttrs args [ "rocksdb" ])).overrideAttrs rec {
-  pname = "rocksdb";
-  version = "11.0.0-4-unstable-2026-04-27";
-  src = fetchFromGitHub {
-    owner = "surrealdb";
-    repo = pname;
-    rev = "c61f6b921d6f1db0bfa1d6f5490f942ebd8ee286";
-    hash = "sha256-SINfQtDNnqaDNnvBosqJsB3PcwUqMv4Zeay0zLJjbGg=";
-  };
-}
