From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb_123: init at 12.3.4
Date: Wed, 24 Jun 2026 08:13:28 +0000
Message-ID: <534850.patch.5bef09dd296b@nixpkgs.nixlore.dev>
In-Reply-To: <534850@nixpkgs.nixlore.dev>
References: <534850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534850/commits/5bef09dd296bab94faf7dbfc1d0ac22d8d9a78a9
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes: https://mariadb.com/docs/release-notes/community-server/12.3/mariadb-12.3-changes-and-improvements
---
 pkgs/servers/sql/mariadb/default.nix | 5 +++++
 pkgs/top-level/all-packages.nix      | 1 +
 2 files changed, 6 insertions(+)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 0511f67b487f..19eae9772846 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -442,4 +442,9 @@ self: {
     version = "11.8.10";
     hash = "sha256-d9Yqhkd9W4NtqWD1Io604TRYaSq3dfKtldVf1KTTsRc=";
   };
+  mariadb_123 = self.callPackage generic {
+    # Supported until June 2029
+    version = "12.3.4";
+    hash = "sha256-dark1I35BXNOJKhblVu83EP0sSK0ULxK0ryS9dGsV40=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a82362873bd6..4eb3c30cb10b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6751,6 +6751,7 @@ with pkgs;
     mariadb_1011
     mariadb_114
     mariadb_118
+    mariadb_123
     ;
   mariadb = mariadb_114;
   mariadb-embedded = mariadb.override { withEmbedded = true; };
