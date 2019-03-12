From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 1.37.36 -> 1.38.28
Date: Tue, 12 Mar 2019 16:12:42 +0000
Message-ID: <56406.c472068207@nixpkgs.nixlore.dev>
In-Reply-To: <56406@nixpkgs.nixlore.dev>
References: <56406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56406#issuecomment-472068207
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same(?) error with 1.38.28.
```bash
mkdir -p www/wasm
make -C client_cpp
make[1]: Entering directory '/build/go/src/github.com/bakape/meguca/client_cpp'
rm -f *.wasm *.wast *.js *.wasm.map *.js
make -C brunhild
make[2]: Entering directory '/build/go/src/github.com/bakape/meguca/client_cpp/brunhild'
emcc view.cc -o view.bc -std=c++1z --bind -O3 -g0 --llvm-lto 3 -I/build/go/src/github.com/bakape/meguca/client_cpp/json/include -Wall -Wextra -Wno-switch -Wno-unused-parameter -Werror
emcc util.cc -o util.bc -std=c++1z --bind -O3 -g0 --llvm-lto 3 -I/build/go/src/github.com/bakape/meguca/client_cpp/json/include -Wall -Wextra -Wno-switch -Wno-unused-parameter -Werror
emcc mutations.cc -o mutations.bc -std=c++1z --bind -O3 -g0 --llvm-lto 3 -I/build/go/src/github.com/bakape/meguca/client_cpp/json/include -Wall -Wextra -Wno-switch -Wno-unused-parameter -Werror
emcc node.cc -o node.bc -std=c++1z --bind -O3 -g0 --llvm-lto 3 -I/build/go/src/github.com/bakape/meguca/client_cpp/json/include -Wall -Wextra -Wno-switch -Wno-unused-parameter -Werror
emcc events.cc -o events.bc -std=c++1z --bind -O3 -g0 --llvm-lto 3 -I/build/go/src/github.com/bakape/meguca/client_cpp/json/include -Wall -Wextra -Wno-switch -Wno-unused-parameter -Werror
emcc init.cc -o init.bc -std=c++1z --bind -O3 -g0 --llvm-lto 3 -I/build/go/src/github.com/bakape/meguca/client_cpp/json/include -Wall -Wextra -Wno-switch -Wno-unused-parameter -Werror
Traceback (most recent call last):
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/emcc.py", line 41, in <module>
    from tools import shared, system_libs, client_mods, js_optimizer, jsrun
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/shared.py", line 1006, in <module>
    check_vanilla()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/shared.py", line 981, in check_vanilla
    is_vanilla_file = temp_cache.get('is_vanilla', get_vanilla_file, extension='.txt')
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/cache.py", line 106, in get
    self.acquire_cache_lock()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/cache.py", line 60, in acquire_cache_lock
    self.filelock.acquire(60)
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/filelock.py", line 240, in acquire
    self._acquire()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/filelock.py", line 360, in _acquire
    fd = os.open(self._lock_file, open_mode)
OSError: [Errno 2] No such file or directory: '/homeless-shelter/.emscripten_cache.lock'
Traceback (most recent call last):
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/emcc.py", line 41, in <module>
    from tools import shared, system_libs, client_mods, js_optimizer, jsrun
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/shared.py", line 1006, in <module>
    check_vanilla()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/shared.py", line 981, in check_vanilla
    is_vanilla_file = temp_cache.get('is_vanilla', get_vanilla_file, extension='.txt')
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/cache.py", line 106, in get
    self.acquire_cache_lock()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/cache.py", line 60, in acquire_cache_lock
    self.filelock.acquire(60)
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/filelock.py", line 240, in acquire
    self._acquire()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/filelock.py", line 360, in _acquire
    fd = os.open(self._lock_file, open_mode)
OSError: [Errno 2] No such file or directory: '/homeless-shelter/.emscripten_cache.lock'
Traceback (most recent call last):
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/emcc.py", line 41, in <module>
    from tools import shared, system_libs, client_mods, js_optimizer, jsrun
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/shared.py", line 1006, in <module>
    check_vanilla()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/shared.py", line 981, in check_vanilla
    is_vanilla_file = temp_cache.get('is_vanilla', get_vanilla_file, extension='.txt')
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/cache.py", line 106, in get
    self.acquire_cache_lock()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/cache.py", line 60, in acquire_cache_lock
    self.filelock.acquire(60)
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/filelock.py", line 240, in acquire
    self._acquire()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/filelock.py", line 360, in _acquire
    fd = os.open(self._lock_file, open_mode)
OSError: [Errno 2] No such file or directory: '/homeless-shelter/.emscripten_cache.lock'
make[2]: *** [Makefile:10: mutations.bc] Error 1
make[2]: *** Waiting for unfinished jobs....
Traceback (most recent call last):
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/emcc.py", line 41, in <module>
    from tools import shared, system_libs, client_mods, js_optimizer, jsrun
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/shared.py", line 1006, in <module>
    check_vanilla()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/shared.py", line 981, in check_vanilla
    is_vanilla_file = temp_cache.get('is_vanilla', get_vanilla_file, extension='.txt')
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/cache.py", line 106, in get
    self.acquire_cache_lock()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/cache.py", line 60, in acquire_cache_lock
    self.filelock.acquire(60)
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/filelock.py", line 240, in acquire
    self._acquire()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/filelock.py", line 360, in _acquire
    fd = os.open(self._lock_file, open_mode)
OSError: [Errno 2] No such file or directory: '/homeless-shelter/.emscripten_cache.lock'
make[2]: *** [Makefile:10: node.bc] Error 1
make[2]: *** [Makefile:10: util.bc] Error 1
make[2]: *** [Makefile:10: init.bc] Error 1
Traceback (most recent call last):
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/emcc.py", line 41, in <module>
    from tools import shared, system_libs, client_mods, js_optimizer, jsrun
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/shared.py", line 1006, in <module>
    check_vanilla()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/shared.py", line 981, in check_vanilla
    is_vanilla_file = temp_cache.get('is_vanilla', get_vanilla_file, extension='.txt')
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/cache.py", line 106, in get
    self.acquire_cache_lock()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/cache.py", line 60, in acquire_cache_lock
    self.filelock.acquire(60)
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/filelock.py", line 240, in acquire
    self._acquire()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/filelock.py", line 360, in _acquire
    fd = os.open(self._lock_file, open_mode)
OSError: [Errno 2] No such file or directory: '/homeless-shelter/.emscripten_cache.lock'
Traceback (most recent call last):
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/emcc.py", line 41, in <module>
    from tools import shared, system_libs, client_mods, js_optimizer, jsrun
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/shared.py", line 1006, in <module>
    check_vanilla()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/shared.py", line 981, in check_vanilla
    is_vanilla_file = temp_cache.get('is_vanilla', get_vanilla_file, extension='.txt')
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/cache.py", line 106, in get
    self.acquire_cache_lock()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/cache.py", line 60, in acquire_cache_lock
    self.filelock.acquire(60)
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/filelock.py", line 240, in acquire
    self._acquire()
  File "/nix/store/8rzk632j5y8cbn23fdj82lhyzidjyjfl-emscripten-1.38.28/share/emscripten/tools/filelock.py", line 360, in _acquire
    fd = os.open(self._lock_file, open_mode)
OSError: [Errno 2] No such file or directory: '/homeless-shelter/.emscripten_cache.lock'
make[2]: *** [Makefile:10: events.bc] Error 1
make[2]: *** [Makefile:10: view.bc] Error 1
make[2]: Leaving directory '/build/go/src/github.com/bakape/meguca/client_cpp/brunhild'
make[1]: *** [Makefile:21: all] Error 2
make[1]: Leaving directory '/build/go/src/github.com/bakape/meguca/client_cpp'
make: *** [Makefile:26: wasm] Error 2
builder for '/nix/store/d6fgx0mxy2040s0bsq2cdd8x37ljannn-meguca-unstable-2019-03-12.drv' failed with exit code 2
error: build of '/nix/store/d6fgx0mxy2040s0bsq2cdd8x37ljannn-meguca-unstable-2019-03-12.drv' failed
```
