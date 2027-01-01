From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] surrealdb-rocksdb: init at 11.0.0-4-unstable-2026-04-27
Date: Fri, 01 Jan 2027 09:53:33 +0000
Message-ID: <610097.patch.85d70fdf42f6@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/85d70fdf42f6ea9899fecef51c3d73b81ab778b2
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`surrealdb` with the rocksdb backend no longer builds/compiles with the
official releases of `rocksdb` since `surrealdb@3.1.0` [1].

Discovered upstream added custom bindings to support "UDT-aware range delete
bindings" [2], which is only found in their fork of `rocksdb`. Specifically,
in the `cloud/11.0.0-4` branch [3,4].

Related to:
  [1] https://github.com/surrealdb/surrealdb/blob/v3.1.0/Cargo.lock#L7349
  [2] https://github.com/surrealdb/rust-rocksdb/pull/8
  [3] https://github.com/surrealdb/rocksdb/commit/c61f6b921d6f1db0bfa1d6f5490f942ebd8ee286
  [4] https://github.com/surrealdb/rocksdb/pull/1

(cherry picked from commit 6c9158cf191107cc8c476080a253c80e4fb60790)
---
 pkgs/by-name/su/surrealdb-rocksdb/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/su/surrealdb-rocksdb/package.nix

diff --git a/pkgs/by-name/su/surrealdb-rocksdb/package.nix b/pkgs/by-name/su/surrealdb-rocksdb/package.nix
new file mode 100644
index 000000000000..3d94896ceef9
--- /dev/null
+++ b/pkgs/by-name/su/surrealdb-rocksdb/package.nix
@@ -0,0 +1,16 @@
+{
+  rocksdb,
+  fetchFromGitHub,
+  ...
+}@args:
+
+(rocksdb.override (builtins.removeAttrs args [ "rocksdb" ])).overrideAttrs rec {
+  pname = "rocksdb";
+  version = "11.0.0-4-unstable-2026-04-27";
+  src = fetchFromGitHub {
+    owner = "surrealdb";
+    repo = pname;
+    rev = "c61f6b921d6f1db0bfa1d6f5490f942ebd8ee286";
+    hash = "sha256-SINfQtDNnqaDNnvBosqJsB3PcwUqMv4Zeay0zLJjbGg=";
+  };
+}
