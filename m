From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] [WIP] usql: init at 0.7.8
Date: Tue, 26 May 2020 00:09:21 +0000
Message-ID: <88909.patch.d61427e995cc@nixpkgs.nixlore.dev>
In-Reply-To: <88909@nixpkgs.nixlore.dev>
References: <88909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88909/commits/d61427e995ccc1e82fbe0873e31b5fa2503f5643
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/usql/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/admin/usql/default.nix

diff --git a/pkgs/tools/admin/usql/default.nix b/pkgs/tools/admin/usql/default.nix
new file mode 100644
index 000000000000..d2615d17e63f
--- /dev/null
+++ b/pkgs/tools/admin/usql/default.nix
@@ -0,0 +1,28 @@
+{ buildGoModule
+, fetchFromGitHub
+, icu
+}:
+
+buildGoModule rec {
+  pname = "usql";
+  version = "0.7.8";
+  src = fetchFromGitHub {
+    owner = "xo";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-hgglafqRDvWoMFynoiXdedfhNYrdUMh7tTxkJS2fr3s=";
+  };
+  vendorHash = "sha256-UMucjhd9J4mciHHujxPHr1dk/un6dGHG3ejrGxNYA0w=";
+  buildInputs = [ icu ];
+  buildPhase = ''
+    outdir=$out/bin
+    mkdir -p $outdir
+    pkg="github.com/xo/usql"
+    go build \
+      -tags "most sqlite_app_armor sqlite_icu sqlite_fts5 sqlite_introspect 
+      sqlite_json1 sqlite_stat4 sqlite_userauth sqlite_vtable no_adodb no_ql" \
+      -ldflags "-s -w -X $pkg/text.CommandVersion=${version}" \
+      -o $outdir/usql
+
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ed66b372678..1ab58d0a2318 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9323,6 +9323,8 @@ in
 
   urweb = callPackage ../development/compilers/urweb { };
 
+  usql = callPackage ../tools/admin/usql {};
+
   vlang = callPackage ../development/compilers/vlang { };
 
   vala-lint = callPackage ../development/tools/vala-lint { };
