From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vlang: 0.1.21 -> 0.1.23.1
Date: Wed, 04 Dec 2019 14:18:56 +0000
Message-ID: <74985.patch.f3d61724831e@nixpkgs.nixlore.dev>
In-Reply-To: <74985@nixpkgs.nixlore.dev>
References: <74985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74985/commits/f3d61724831eb228051c393bbb31d4f47878c8f0
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilation-fixes-after-a7054b6.patch     | 156 ++++++++++++++++++
 pkgs/development/compilers/vlang/default.nix  |  16 +-
 2 files changed, 166 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/compilers/vlang/compilation-fixes-after-a7054b6.patch

diff --git a/pkgs/development/compilers/vlang/compilation-fixes-after-a7054b6.patch b/pkgs/development/compilers/vlang/compilation-fixes-after-a7054b6.patch
new file mode 100644
index 000000000000..42e7bae436c9
--- /dev/null
+++ b/pkgs/development/compilers/vlang/compilation-fixes-after-a7054b6.patch
@@ -0,0 +1,156 @@
+diff --git a/vlib/compiler/gen_c.v b/vlib/compiler/gen_c.v
+index 9c1608a..f63a47a 100644
+--- a/vlib/compiler/gen_c.v
++++ b/vlib/compiler/gen_c.v
+@@ -485,15 +485,17 @@ fn (p mut Parser) gen_struct_init(typ string, t Type) bool {
+ 		}
+ 	}
+ 	else {
+-		// TODO tmp hack for 0 pointers init
+-		// &User{!} ==> 0
+ 		if p.tok == .not {
++			// old &User{!} ==> 0 hack
++			p.error('use `$t.name(0)` instead of `&$t.name{!}`')
++			/*
+ 			p.next()
+ 			p.gen('0')
+ 			p.check(.rcbr)
+ 			return true
++			*/
+ 		}
+-		p.gen('($t.name*)memdup(&($t.name)  {')
++		p.gen('($t.name*)memdup(&($t.name) {')
+ 	}
+ 	return false
+ }
+diff --git a/vlib/gg/gg.v b/vlib/gg/gg.v
+index c986041..d453a1f 100644
+--- a/vlib/gg/gg.v
++++ b/vlib/gg/gg.v
+@@ -70,13 +70,13 @@ pub mut:
+ 
+ // fn new_context(width, height int, use_ortho bool, font_size int) *GG {
+ pub fn new_context(cfg Cfg) &GG {
+-	mut window := &glfw.Window{!}
++	mut window := &glfw.Window(0)
+ 	if cfg.create_window {
+ 		if cfg.resizable {
+ 			glfw.window_hint(C.GLFW_RESIZABLE, 1)
+ 		} else {
+ 			glfw.window_hint(C.GLFW_RESIZABLE, 0)
+-		}	
++		}
+ 		window = glfw.create_window(glfw.WinCfg{
+ 			title: cfg.window_title
+ 			width: cfg.width
+diff --git a/vlib/http/backend_nix.v b/vlib/http/backend_nix.v
+index d871e0c..2c1acdf 100644
+--- a/vlib/http/backend_nix.v
++++ b/vlib/http/backend_nix.v
+@@ -73,7 +73,7 @@ fn (req &Request) ssl_do(port int, method, host_name, path string) ?Response {
+ 	res = C.BIO_set_conn_hostname(web, addr.str)
+ 	if res != 1 {
+ 	}
+-	ssl := &C.SSL{!}
++	ssl := &C.SSL(0)
+ 	C.BIO_get_ssl(web, &ssl)
+ 	if isnil(ssl) {
+ 	}
+diff --git a/vlib/net/socket.v b/vlib/net/socket.v
+index 2bcd78b..59e9880 100644
+--- a/vlib/net/socket.v
++++ b/vlib/net/socket.v
+@@ -29,7 +29,7 @@ mut:
+ 	ai_socktype int
+ 	ai_flags int
+ 	ai_protocol int
+-	ai_addrlen int	
++	ai_addrlen int
+ 	ai_addr voidptr
+ 	ai_canonname voidptr
+ 	ai_next voidptr
+@@ -174,9 +174,9 @@ pub fn (s Socket) connect(address string, port int) ?int {
+ 	hints.ai_canonname = C.NULL
+ 	hints.ai_addr = C.NULL
+ 	hints.ai_next = C.NULL
+-	
+ 
+-	info := &C.addrinfo{!}
++
++	info := &C.addrinfo(0)
+ 	sport := '$port'
+ 	info_res := C.getaddrinfo(address.str, sport.str, &hints, &info)
+ 	if info_res != 0 {
+diff --git a/vlib/os/os_nix.v b/vlib/os/os_nix.v
+index 06885ed..2989ad1 100644
+--- a/vlib/os/os_nix.v
++++ b/vlib/os/os_nix.v
+@@ -31,7 +31,7 @@ pub fn ls(path string) ?[]string {
+ 	if isnil(dir) {
+ 		return error('ls() couldnt open dir "$path"')
+ 	}
+-	mut ent := &C.dirent{!}
++	mut ent := &C.dirent(0)
+ 	for {
+ 		ent = C.readdir(dir)
+ 		if isnil(ent) {
+diff --git a/vlib/sqlite/sqlite.v b/vlib/sqlite/sqlite.v
+index 131be42..e3dd3ba 100644
+--- a/vlib/sqlite/sqlite.v
++++ b/vlib/sqlite/sqlite.v
+@@ -19,13 +19,13 @@ pub mut:
+ }
+ 
+ pub fn connect(path string) DB {
+-	db := &C.sqlite3{!}
++	db := &C.sqlite3(0)
+ 	C.sqlite3_open(path.str, &db)
+ 	return DB {conn: db}
+ }
+ 
+ pub fn (db DB) q_int(query string) int {
+-	stmt := &C.sqlite3_stmt{!}
++	stmt := &C.sqlite3_stmt(0)
+ 	C.sqlite3_prepare_v2(db.conn, query.str, - 1, &stmt, 0)
+ 	C.sqlite3_step(stmt)
+ 	res := C.sqlite3_column_int(stmt, 0)
+@@ -41,7 +41,7 @@ fn C.sqlite3_prepare_v2()
+ fn C.sqlite3_finalize()
+ 
+ pub fn (db DB) q_string(query string) string {
+-	stmt := &C.sqlite3_stmt{!}
++	stmt := &C.sqlite3_stmt(0)
+ 	C.sqlite3_prepare_v2(db.conn, query.str, - 1, &stmt, 0)
+ 	C.sqlite3_step(stmt)
+ 	f := C.sqlite3_column_text(stmt, 0)
+@@ -53,7 +53,7 @@ pub fn (db DB) q_string(query string) string {
+ fn C.sqlite3_column_count(voidptr) int
+ 
+ pub fn (db DB) exec(query string) []Row {
+-	stmt := &C.sqlite3_stmt{!}
++	stmt := &C.sqlite3_stmt(0)
+ 	C.sqlite3_prepare_v2(db.conn, query.str, - 1, &stmt, 0)
+ 	nr_cols := C.sqlite3_column_count(stmt)
+ 	//println('nr cols $nr_cols')
+@@ -62,7 +62,7 @@ pub fn (db DB) exec(query string) []Row {
+ 		ret := C.sqlite3_step(stmt)
+ 		if ret != 0x64 {
+ 			break
+-		}	
++		}
+ 		mut row := Row{}
+ 		for i in 0..nr_cols {
+ 			val := tos_clone(C.sqlite3_column_text(stmt, i))
+diff --git a/vlib/time/time.v b/vlib/time/time.v
+index a300471..11a96eb 100644
+--- a/vlib/time/time.v
++++ b/vlib/time/time.v
+@@ -102,7 +102,7 @@ fn C.time(int) C.time_t
+ 
+ pub fn now() Time {
+ 	t := C.time(0)
+-	mut now := &C.tm{!}
++	mut now := &C.tm(0)
+ 	now = C.localtime(&t)
+ 	return convert_ctime(now)
+ }
diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
index dd4e7c8efd70..1e8f6f1e23b9 100644
--- a/pkgs/development/compilers/vlang/default.nix
+++ b/pkgs/development/compilers/vlang/default.nix
@@ -4,32 +4,36 @@ assert stdenv.hostPlatform.isUnix -> upx != null;
 
 stdenv.mkDerivation rec {
   pname = "vlang";
-  version = "0.1.21";
+  version = "0.1.23.1";
 
   src = fetchFromGitHub {
     owner = "vlang";
     repo = "v";
     rev = version;
-    sha256 = "0npd7a7nhd6r9mr99naib9scqk30209hz18nxif27284ckjbl4fk";
+    sha256 = "0d3i6ay9ib9i5liybfl23hd6nl20wdkn5gspvwiyvajqygz2vffp";
   };
 
   # V compiler source translated to C for bootstrap.
-  # Use matching v.c release commit for now, 0.1.21 release is not available.
+  # Using matching v.c release commit
   vc = fetchFromGitHub {
     owner = "vlang";
     repo = "vc";
-    rev = "950a90b6acaebad1c6ddec5486fc54307e38a9cd";
-    sha256 = "1dh5l2m207rip1xj677hvbp067inw28n70ddz5wxzfpmaim63c0l";
+    rev = "66368fffce007edc7f49fa8e51de5a07bac17773";
+    sha256 = "02l7g81pp9k5jgbazpkdrqphy3pr075s0h8b3wfsyhrnjz13kdiq";
   };
 
   enableParallelBuilding = true;
   propagatedBuildInputs = [ glfw freetype openssl ]
     ++ stdenv.lib.optional stdenv.hostPlatform.isUnix upx;
 
+  patches = [
+    ./compilation-fixes-after-a7054b6.patch
+  ];
+
   buildPhase = ''
     runHook preBuild
     cc -std=gnu11 $CFLAGS -w -o v $vc/v.c -lm $LDFLAGS
-    ./v -prod -cflags `$CFLAGS` -o v compiler
+    ./v -prod -cflags `$CFLAGS` -o v v.v
     # Exclude thirdparty/vschannel as it is windows-specific.
     find thirdparty -path thirdparty/vschannel -prune -o -type f -name "*.c" -execdir cc -std=gnu11 $CFLAGS -w -c {} $LDFLAGS ';'
     runHook postBuild
