From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.sqlcipher
Date: Sat, 02 Jan 2027 04:11:03 +0000
Message-ID: <610425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610425
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

I have checked out current `master` branch at ce6632905f0e25580060b149d44bd1716b42fae2
Running `nix build .#pkgsStatic.sqlcipher` fails with `rename: not enough arguments` during `installPhase`.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

Hydra does not seem to build static packages

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/hnqqci8k0irkl67fxns3i1sryhq41wyw-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/sh"
configure flags: --prefix=/nix/store/m5iswf0y2sc3fmm5b5wxj3qkvlj1j6as-sqlcipher-static-x86_64-unknown-linux-musl-4.21.0 --enable-threadsafe --with-readline-inc=-I/nix/store/329pcxz2861yf48xfazfd6f80qqnbaaw-readline-static-x86_64-unknown-linux-musl-8.3p3-dev/include --enable-load-extension --enable-static --disable-shared --disable-shared --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-musl
Configuring SQLite version 3.54.1
Host System...x86_64-unknown-linux-musl
Build System...x86_64-unknown-linux-gnu
Source dir = /build/source
Build dir  = /build/source
C compiler... x86_64-unknown-linux-musl-gcc  
C++ compiler... x86_64-unknown-linux-musl-g++  
Build C compiler...gcc
Checking for stdlib.h...ok
Checking for sys/types.h...ok
Checking if -D_FILE_OFFSET_BITS=64 is needed...no
SQLITE_DEBUG build? no
Looking for install ... /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/install
Checking for int8_t...ok
Checking for int16_t...ok
Checking for int32_t...ok
Checking for int64_t...ok
Checking for intptr_t...ok
Checking for uint8_t...ok
Checking for uint16_t...ok
Checking for uint32_t...ok
Checking for uint64_t...ok
Checking for uintptr_t...ok
Checking for gmtime_r...ok
Checking for isnan...not found
Checking for localtime_r...ok
Checking for localtime_s...not found
Checking for usleep...ok
Checking for utime...ok
Checking for pread...ok
Checking for pread64...not found
Checking for pwrite...ok
Checking for pwrite64...not found
Checking libs for fdatasync...none needed
Checking libs for nanosleep...none needed
Checking for sys/types.h...(cached) ok
Checking for sys/stat.h...ok
Checking for dlfcn.h...ok
Checking for unistd.h...ok
Checking for stdlib.h...ok
Checking for malloc.h...ok
Checking for memory.h...ok
Checking for string.h...ok
Checking for strings.h...ok
Checking for inttypes.h...ok
Checking for zlib.h...ok
Checking libs for deflate...-lz
Use amalgamation for builds? yes
Use gcov? no
test-runner flags: no
Use #line macros in the amalgamation: no
Checking whether the C compiler accepts -fsanitize=address...yes
Checking whether the C compiler accepts -fsanitize=bounds-strict...yes
Checking for a suitable tcl... 
Checking for tclsh9.1...no
Checking for tclsh9.0...no
Checking for tclsh8.6.../nix/store/cswrjpxzb59l5vwl3shw7152x84y3hvs-tcl-8.6.16/bin/tclsh8.6
WARNING: [ sqlite-check-tcl ]: Cannot ask /nix/store/cswrjpxzb59l5vwl3shw7152x84y3hvs-tcl-8.6.16/bin/tclsh8.6 to recommend a tclConfig.sh because we are cross compiling.
Using tclsh: /nix/store/cswrjpxzb59l5vwl3shw7152x84y3hvs-tcl-8.6.16/bin/tclsh8.6
WARNING: [ sqlite-check-tcl ]: Found tclsh (/nix/store/cswrjpxzb59l5vwl3shw7152x84y3hvs-tcl-8.6.16/bin/tclsh8.6) but no tclConfig.sh.

    WARNING: Cannot find a usable tclConfig.sh file.  Use
    --with-tcl=DIR to specify a directory where tclConfig.sh can be
    found.  SQLite does not use Tcl internally, but some optional
    components require Tcl, including tests and sqlite3_analyzer.

Checking for Tcl to use for code generation... 
Checking for dirent.h...ok
Checking for sys/time.h...ok
Checking for realpath...ok
Tcl for code generation: jimsh
Emscripten SDK? not found
Statically link tclsqlite3? no
Statically link CLI shell? no
Checking for AVX2 flags for vec1... -mavx2 -mfma
Checking whether the C compiler accepts -rpath /nix/store/m5iswf0y2sc3fmm5b5wxj3qkvlj1j6as-sqlcipher-static-x86_64-unknown-linux-musl-4.21.0/lib...no
Checking whether the C compiler accepts -Wl,-rpath,/nix/store/m5iswf0y2sc3fmm5b5wxj3qkvlj1j6as-sqlcipher-static-x86_64-unknown-linux-musl-4.21.0/lib...yes
Support threadsafe operation? Checking for libs...
Checking libs for pthread_create...none needed
Checking libs for pthread_mutexattr_init...none needed
Checking libs for dlopen...none needed
Loadable extension support enabled. 
Checking libs for ceil...none needed
Enabling math SQL functions
ICU support is disabled.
Checking for line-editing capability...
Checking libs for tgetent...-lncurses
Checking libs for readline...-lreadline
Using readline flags: -I/nix/store/329pcxz2861yf48xfazfd6f80qqnbaaw-readline-static-x86_64-unknown-linux-musl-8.3p3-dev/include -lreadline -lncurses
Line-editing support for the sqlite3 shell: readline
Build shared library? no
Build static library? yes
Feature flags...
  - fts3
  - fts4
  - fts5
  - geopoly
  - rtree
  - session
  - update-limit
  - memsys5
  - memsys3
  - scanstatus
  - column-metadata
  - dbpage
  - dbstat
  - carray
  + json
Library feature flags: -DSQLITE_ENABLE_MATH_FUNCTIONS -DSQLITE_ENABLE_PERCENTILE -DSQLITE_HAVE_ZLIB=1 -DSQLITE_THREADSAFE=1
Shell options: -DHAVE_READLINE=1 -DSQLITE_DQS=0 -DSQLITE_ENABLE_BYTECODE_VTAB -DSQLITE_ENABLE_DBPAGE_VTAB -DSQLITE_ENABLE_DBSTAT_VTAB -DSQLITE_ENABLE_EXPLAIN_COMMENTS -DSQLITE_ENABLE_FTS4 -DSQLITE_ENABLE_OFFSET_SQL_FUNC -DSQLITE_ENABLE_PERCENTILE -DSQLITE_ENABLE_RTREE -DSQLITE_ENABLE_STMTVTAB -DSQLITE_ENABLE_UNKNOWN_SQL_FUNCTION -DSQLITE_HAVE_ZLIB=1 -DSQLITE_STRICT_SUBTYPE=1
Created Makefile from Makefile.in
Created sqlite3.pc from sqlite3.pc.in
Created sqlite_cfg.h
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash
touch .main.mk.checks
gcc -g -o mksourceid /build/source/tool/mksourceid.c
gcc -g -o jimsh -O1 -DHAVE_REALPATH /build/source/autosetup/jimsh0.c
./jimsh /build/source/tool/mksqlite3h.tcl /build/source -o sqlite3.h
./jimsh /build/source/tool/mkctimec.tcl
Overwriting ctime.c...
./jimsh /build/source/tool/mkpragmatab.tcl
Overwriting pragma.h with new pragma table...
./jimsh /build/source/tool/mkcombo.tcl /build/source/ext/qrf/qrf.h /build/source/ext/qrf/qrf.c /build/source/src/tclsqlite.c -o tclsqlite-ex.c
gcc -g -o mkkeywordhash -DSQLITE_ENABLE_MATH_FUNCTIONS -DSQLITE_ENABLE_PERCENTILE -DSQLITE_HAVE_ZLIB=1 -DSQLITE_THREADSAFE=1   /build/source/tool/mkkeywordhash.c
./mkkeywordhash > keywordhash.h
gcc -g -o lemon /build/source/tool/lemon.c
cp /build/source/tool/lempar.c .
cp /build/source/src/parse.y .
./lemon -DSQLITE_ENABLE_MATH_FUNCTIONS -DSQLITE_ENABLE_PERCENTILE -DSQLITE_HAVE_ZLIB=1 -DSQLITE_THREADSAFE=1   -S parse.y
cat parse.h /build/source/src/vdbe.c | ./jimsh /build/source/tool/mkopcodeh.tcl >opcodes.h
./jimsh /build/source/tool/mkopcodec.tcl opcodes.h >opcodes.c
./jimsh /build/source/tool/mkshellc.tcl shell.c
cp /build/source/ext/fts5/fts5parse.y .
rm -f fts5parse.h
./lemon  -S fts5parse.y
./jimsh /build/source/ext/fts5/tool/mkfts5c.tcl
cp /build/source/ext/fts5/fts5.h .
rm -rf tsrc
mkdir tsrc
cp -f /build/source/src/sqlcipher.h /build/source/src/sqlcipher.c /build/source/src/crypto_libtomcrypt.c /build/source/src/crypto_openssl.c /build/source/src/crypto_cc.c /build/source/src/alter.c /build/source/src/analyze.c /build/source/src/attach.c /build/source/src/auth.c /build/source/src/backup.c /build/source/src/bitvec.c /build/source/src/btmutex.c /build/source/src/btree.c /build/source/src/btree.h /build/source/src/btreeInt.h /build/source/src/build.c /build/source/src/callback.c /build/source/src/carray.c /build/source/src/complete.c ctime.c /build/source/src/date.c /build/source/src/dbpage.c /build/source/src/dbstat.c /build/source/src/delete.c /build/source/src/expr.c /build/source/src/fault.c /build/source/src/fkey.c /build/source/src/func.c /build/source/src/global.c /build/source/src/hash.c /build/source/src/hash.h /build/source/src/hwtime.h /build/source/src/insert.c /build/source/src/json.c /build/source/src/legacy.c /build/source/src/loadext.c /build/source/src/main.c /build/source/src/malloc.c /build/source/src/mem0.c /build/source/src/mem1.c /build/source/src/mem2.c /build/source/src/mem3.c /build/source/src/mem5.c /build/source/src/memdb.c /build/source/src/memjournal.c /build/source/src/msvc.h /build/source/src/mutex.c /build/source/src/mutex.h /build/source/src/mutex_noop.c /build/source/src/mutex_unix.c /build/source/src/mutex_w32.c /build/source/src/notify.c /build/source/src/os.c /build/source/src/os.h /build/source/src/os_common.h /build/source/src/os_setup.h /build/source/src/os_kv.c /build/source/src/os_unix.c /build/source/src/os_win.c /build/source/src/os_win.h /build/source/src/pager.c /build/source/src/pager.h /build/source/src/parse.y /build/source/src/pcache.c /build/source/src/pcache.h /build/source/src/pcache1.c /build/source/src/pragma.c pragma.h /build/source/src/prepare.c /build/source/src/printf.c /build/source/src/random.c /build/source/src/resolve.c /build/source/src/rowset.c /build/source/src/select.c /build/source/src/status.c /build/source/src/shell.c.in /build/source/src/sqlite.h.in /build/source/src/sqlite3ext.h /build/source/src/sqliteInt.h /build/source/src/sqliteLimit.h /build/source/src/table.c tclsqlite-ex.c /build/source/src/threads.c /build/source/src/tokenize.c /build/source/src/treeview.c /build/source/src/trigger.c /build/source/src/utf.c /build/source/src/update.c /build/source/src/upsert.c /build/source/src/util.c /build/source/src/vacuum.c /build/source/src/vdbe.c /build/source/src/vdbe.h /build/source/src/vdbeapi.c /build/source/src/vdbeaux.c /build/source/src/vdbeblob.c /build/source/src/vdbemem.c /build/source/src/vdbesort.c /build/source/src/vdbetrace.c /build/source/src/vdbevtab.c /build/source/src/vdbeInt.h /build/source/src/vtab.c /build/source/src/vxworks.h /build/source/src/wal.c /build/source/src/wal.h /build/source/src/walker.c /build/source/src/where.c /build/source/src/wherecode.c /build/source/src/whereexpr.c /build/source/src/whereInt.h /build/source/src/window.c /build/source/ext/fts3/fts3.c /build/source/ext/fts3/fts3.h /build/source/ext/fts3/fts3Int.h /build/source/ext/fts3/fts3_aux.c /build/source/ext/fts3/fts3_expr.c /build/source/ext/fts3/fts3_hash.c /build/source/ext/fts3/fts3_hash.h /build/source/ext/fts3/fts3_icu.c /build/source/ext/fts3/fts3_porter.c /build/source/ext/fts3/fts3_snippet.c /build/source/ext/fts3/fts3_tokenizer.h /build/source/ext/fts3/fts3_tokenizer.c /build/source/ext/fts3/fts3_tokenizer1.c /build/source/ext/fts3/fts3_tokenize_vtab.c /build/source/ext/fts3/fts3_unicode.c /build/source/ext/fts3/fts3_unicode2.c /build/source/ext/fts3/fts3_write.c /build/source/ext/icu/sqliteicu.h /build/source/ext/icu/icu.c /build/source/ext/rtree/rtree.h /build/source/ext/rtree/rtree.c /build/source/ext/rtree/geopoly.c /build/source/ext/session/sqlite3session.c /build/source/ext/session/sqlite3session.h /build/source/ext/rbu/sqlite3rbu.h /build/source/ext/rbu/sqlite3rbu.c /build/source/ext/misc/stmt.c keywordhash.h opcodes.c opcodes.h parse.c parse.h sqlite_cfg.h shell.c sqlite3.h tsrc
rm -f tsrc/sqlite.h.in tsrc/parse.y
./jimsh /build/source/tool/vdbe-compress.tcl  <tsrc/vdbe.c >vdbe.new
mv -f vdbe.new tsrc/vdbe.c
cp fts5.c fts5.h tsrc
touch .target_source
gcc -g -o src-verify /build/source/tool/src-verify.c
./jimsh /build/source/tool/mksqlite3c.tcl --linemacros=0 
cp tsrc/sqlite3ext.h .
cp /build/source/ext/session/sqlite3session.h .
x86_64-unknown-linux-musl-gcc -DNDEBUG -fPIC -O2  -DSQLITE_ENABLE_MATH_FUNCTIONS -DSQLITE_ENABLE_PERCENTILE -DSQLITE_HAVE_ZLIB=1 -DSQLITE_THREADSAFE=1    -D_HAVE_SQLITE_CONFIG_H -DBUILD_sqlite -I. -I/build/source/src -I/build/source/ext/rtree -I/build/source/ext/icu -I/build/source/ext/fts3 -I/build/source/ext/session -I/build/source/ext/misc -c sqlite3.c
x86_64-unknown-linux-musl-ar cr libsqlite3.a sqlite3.o
x86_64-unknown-linux-musl-gcc -DNDEBUG -fPIC -O2  -DSQLITE_ENABLE_MATH_FUNCTIONS -DSQLITE_ENABLE_PERCENTILE -DSQLITE_HAVE_ZLIB=1 -DSQLITE_THREADSAFE=1    -D_HAVE_SQLITE_CONFIG_H -DBUILD_sqlite -I. -I/build/source/src -I/build/source/ext/rtree -I/build/source/ext/icu -I/build/source/ext/fts3 -I/build/source/ext/session -I/build/source/ext/misc  -o sqlite3 \
	shell.c sqlite3.c \
	 \
	-I/nix/store/329pcxz2861yf48xfazfd6f80qqnbaaw-readline-static-x86_64-unknown-linux-musl-8.3p3-dev/include -DHAVE_READLINE=1 -DSQLITE_DQS=0 -DSQLITE_ENABLE_BYTECODE_VTAB -DSQLITE_ENABLE_DBPAGE_VTAB -DSQLITE_ENABLE_DBSTAT_VTAB -DSQLITE_ENABLE_EXPLAIN_COMMENTS -DSQLITE_ENABLE_FTS4 -DSQLITE_ENABLE_OFFSET_SQL_FUNC -DSQLITE_ENABLE_PERCENTILE -DSQLITE_ENABLE_RTREE -DSQLITE_ENABLE_STMTVTAB -DSQLITE_ENABLE_UNKNOWN_SQL_FUNCTION -DSQLITE_HAVE_ZLIB=1 -DSQLITE_STRICT_SUBTYPE=1  \
	-Wl,-rpath,/nix/store/m5iswf0y2sc3fmm5b5wxj3qkvlj1j6as-sqlcipher-static-x86_64-unknown-linux-musl-4.21.0/lib    -lz   -lssl -lcrypto -lreadline -lncurses
buildPhase completed in 1 minutes 31 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
install flags: SHELL=/nix/store/q76h188d5hfmxkqxkavljz0vl482sq7p-bash-5.3p20/bin/bash install
+ /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/install -d /nix/store/m5iswf0y2sc3fmm5b5wxj3qkvlj1j6as-sqlcipher-static-x86_64-unknown-linux-musl-4.21.0/lib/pkgconfig
/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/install -m 0644 sqlite3.pc "/nix/store/m5iswf0y2sc3fmm5b5wxj3qkvlj1j6as-sqlcipher-static-x86_64-unknown-linux-musl-4.21.0/lib/pkgconfig"
/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/install -m 0644 libsqlite3.a "/nix/store/m5iswf0y2sc3fmm5b5wxj3qkvlj1j6as-sqlcipher-static-x86_64-unknown-linux-musl-4.21.0/lib"
+ /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/install -d /nix/store/m5iswf0y2sc3fmm5b5wxj3qkvlj1j6as-sqlcipher-static-x86_64-unknown-linux-musl-4.21.0/include
/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/install -m 0644 sqlite3.h "/build/source/src/sqlite3ext.h" "/nix/store/m5iswf0y2sc3fmm5b5wxj3qkvlj1j6as-sqlcipher-static-x86_64-unknown-linux-musl-4.21.0/include"
TCL support disabled, so not installing 3.54.1.so
+ /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/install -d /nix/store/m5iswf0y2sc3fmm5b5wxj3qkvlj1j6as-sqlcipher-static-x86_64-unknown-linux-musl-4.21.0/bin
/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/install sqlite3 "/nix/store/m5iswf0y2sc3fmm5b5wxj3qkvlj1j6as-sqlcipher-static-x86_64-unknown-linux-musl-4.21.0/bin"
+ /nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/install -d /nix/store/m5iswf0y2sc3fmm5b5wxj3qkvlj1j6as-sqlcipher-static-x86_64-unknown-linux-musl-4.21.0/share/man/man1
/nix/store/q6644a4ymkpgp11byxyl1l43l2rljz8b-coreutils-9.12/bin/install -m 0644 "/build/source/sqlite3.1" "/nix/store/m5iswf0y2sc3fmm5b5wxj3qkvlj1j6as-sqlcipher-static-x86_64-unknown-linux-musl-4.21.0/share/man/man1"
rename: not enough arguments
Try 'rename --help' for more information.
```
### Additional context

I want to use pkgsStatic.sqlcipher as a dependency since nixpkgs now disables vendoring for rust packages, but adding pkgsStatic.sqlcipher as an input failed.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.11-arch1-2, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.96.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/04f3sn0kirxmfzkinfg3mw4yl51vkbsy-lix-2.96.0/share`
 - nixpkgs: `/nix/store/1992aizxlqma2nn74jw3m2adz32simkh-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610425
