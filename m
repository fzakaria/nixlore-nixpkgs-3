From: "Rakesh Gupta" <50867187+Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create default.nix for tiledb library
Date: Mon, 05 Aug 2019 05:56:14 +0000
Message-ID: <66017.patch.d78e97ad6cb4@nixpkgs.nixlore.dev>
In-Reply-To: <66017@nixpkgs.nixlore.dev>
References: <66017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66017/commits/d78e97ad6cb470d2bbfb522b6c22a9b466895eca
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tiledb/default.nix | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/development/libraries/tiledb/default.nix

diff --git a/pkgs/development/libraries/tiledb/default.nix b/pkgs/development/libraries/tiledb/default.nix
new file mode 100644
index 000000000000..50de6a00b88e
--- /dev/null
+++ b/pkgs/development/libraries/tiledb/default.nix
@@ -0,0 +1,32 @@
+{ pkgs ? import ./pkgs.nix }:
+
+with pkgs;
+
+  stdenv.mkDerivation rec {
+    name = "tiledb";
+    version = "1.5.1";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "TileDB-Inc";
+      repo = "TileDB";
+      rev = "7236bb29f2aa1ac4de489f0791e9265cb257184d";
+      sha256 = "sha256:0ky0dcv1w1jn1cjn3819aq9xyd2wg80aagf2flxmd916flgr9zjl";
+  };
+
+  makeTarget = "tiledb";
+  outputs = ["py" "out"];
+
+  nativeBuildInputs = [ doxygen cmake zlib lz4 bzip2 zstd spdlog tbb openssl];
+ 
+  buildInputs = with pkgs; [ boost libpqxx catch python];
+
+ 
+  cmakeFlags = [
+  "-DCATCH_INCLUDE_DIR=${catch}/include/catch"
+  "-DTILEDB_SUPERBUILD=OFF"
+  ];
+  
+   meta = with stdenv.lib; {
+  };
+
+}
