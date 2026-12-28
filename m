From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jbofihe: 0.43 -> 0.44
Date: Mon, 28 Dec 2026 03:22:22 +0000
Message-ID: <608327.patch.e8822e1170bb@nixpkgs.nixlore.dev>
In-Reply-To: <608327@nixpkgs.nixlore.dev>
References: <608327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608327/commits/e8822e1170bb703096c565ab758328aa96833522
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit a3cdb3a426fc926a34047f8dd0c3a4c6511f4f35)
---
 .../by-name/jb/jbofihe/fix-gcc14-errors.patch | 37 -------------------
 pkgs/by-name/jb/jbofihe/package.nix           |  9 ++---
 2 files changed, 3 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/jb/jbofihe/fix-gcc14-errors.patch

diff --git a/pkgs/by-name/jb/jbofihe/fix-gcc14-errors.patch b/pkgs/by-name/jb/jbofihe/fix-gcc14-errors.patch
deleted file mode 100644
index 0c95bf305c84..000000000000
--- a/pkgs/by-name/jb/jbofihe/fix-gcc14-errors.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-diff --git a/add_trace_to_tabc.pl b/add_trace_to_tabc.pl
-index 04be787..3186075 100644
---- a/add_trace_to_tabc.pl
-+++ b/add_trace_to_tabc.pl
-@@ -15,11 +15,11 @@
- # COPYRIGHT
- 
- print <<EOF;
--extern elide_trace_reduce(int, int);
--extern elide_trace_shift(int,int);
--extern report_trace_shift(int);
--extern report_trace_reduce(int, int);
--extern report_trace_error(short *yyss, short *yyssp);
-+extern void elide_trace_reduce(int, int);
-+extern void elide_trace_shift(int,int);
-+extern void report_trace_shift(int);
-+extern void report_trace_reduce(int, int);
-+extern void report_trace_error(short *yyss, short *yyssp);
- EOF
- 
- while (<>) {
-diff --git a/dfasyn/n2d.h b/dfasyn/n2d.h
-index b2159ba..6c56abb 100644
---- a/dfasyn/n2d.h
-+++ b/dfasyn/n2d.h
-@@ -181,6 +181,10 @@ Expr * new_xor_expr(Expr *c1, Expr *c2);
- Expr * new_cond_expr(Expr *c1, Expr *c2, Expr *c3);
- Expr * new_sym_expr(char *sym_name);
- 
-+int yyparse(void);
-+void yyerror(char *);
-+int yylex(void);
-+
- void define_symbol(Evaluator *x, char *name, Expr *e);
- void define_result(Evaluator *x, char *string, Expr *e, int early);
- void define_symresult(Evaluator *x, char *string, Expr *e, int early);
-
diff --git a/pkgs/by-name/jb/jbofihe/package.nix b/pkgs/by-name/jb/jbofihe/package.nix
index 192cc97bc778..dab049a8fc3f 100644
--- a/pkgs/by-name/jb/jbofihe/package.nix
+++ b/pkgs/by-name/jb/jbofihe/package.nix
@@ -9,19 +9,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jbofihe";
-  version = "0.43";
+  version = "0.44";
 
   src = fetchFromGitHub {
     owner = "lojban";
     repo = "jbofihe";
-    rev = "v${finalAttrs.version}";
-    sha256 = "1xx7x1256sjncyzx656jl6jl546vn8zz0siymqalz6v9yf341p98";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Aybnpm93URikXrqmYnikzFo9vxm9j/MNdxoil6l41Uw=";
   };
 
   patches = [
-    # fix build with gcc14:
-    # https://github.com/lojban/jbofihe/pull/19
-    ./fix-gcc14-errors.patch
     # fix linking on aarch64-darwin:
     # https://github.com/lojban/jbofihe/pull/21
     ./fix-unaligned-pointers.patch
