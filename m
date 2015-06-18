From: "Brandon Martin" <zmbmartin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rethinkdb: patch sed command on darwin
Date: Thu, 18 Jun 2015 14:46:16 +0000
Message-ID: <8386.patch.d31496b8916a@nixpkgs.nixlore.dev>
In-Reply-To: <8386@nixpkgs.nixlore.dev>
References: <8386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8386/commits/d31496b8916a27fd40f1ecc488942d74115d0ef6
X-GitHub-Login: codedmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/rethinkdb/default.nix     |  2 ++
 pkgs/servers/nosql/rethinkdb/sedDarwin.patch | 11 +++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/servers/nosql/rethinkdb/sedDarwin.patch

diff --git a/pkgs/servers/nosql/rethinkdb/default.nix b/pkgs/servers/nosql/rethinkdb/default.nix
index 2f47d542d00e..9076288d1b13 100644
--- a/pkgs/servers/nosql/rethinkdb/default.nix
+++ b/pkgs/servers/nosql/rethinkdb/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ protobuf boost zlib curl icu jemalloc ];
 
+  patches = if stdenv.isDarwin then [ ./sedDarwin.patch ] else null;
+
   nativeBuildInputs = [ which m4 python ];
 
   meta = {
diff --git a/pkgs/servers/nosql/rethinkdb/sedDarwin.patch b/pkgs/servers/nosql/rethinkdb/sedDarwin.patch
new file mode 100644
index 000000000000..a53f2966d7dd
--- /dev/null
+++ b/pkgs/servers/nosql/rethinkdb/sedDarwin.patch
@@ -0,0 +1,11 @@
+--- a/mk/support/pkg/re2.sh	2015-06-03 11:16:44.000000000 -0600
++++ b/mk/support/pkg/re2.sh	2015-06-03 11:16:59.000000000 -0600
+@@ -12,7 +12,7 @@
+     pkg_copy_src_to_build
+     if [[ "$OS" = Darwin ]]; then
+         # The symbol list is broken on OS X 10.7.5 with XCode 3.2.6
+-        sed -i '' 's/-exported_symbols_list libre2.symbols.darwin//' "$build_dir/Makefile"
++        sed -i 's/-exported_symbols_list libre2.symbols.darwin//' "$build_dir/Makefile"
+         CXXFLAGS="${CXXFLAGS:-} -stdlib=libc++"
+         LDFLAGS="${LDFLAGS:-} -lc++"
+     fi
