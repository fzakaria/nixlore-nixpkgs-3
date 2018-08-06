From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: depending on derivation (built with Meson): derivation not added to PKG_CONFIG_PATH; derivation's own PKG_CONFIG_PATH not inherited
Date: Mon, 06 Aug 2018 13:27:14 +0000
Message-ID: <44515.c410707320@nixpkgs.nixlore.dev>
In-Reply-To: <44515@nixpkgs.nixlore.dev>
References: <44515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44515#issuecomment-410707320
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You do not need to propagate `nonlibc` from `xdpacket` but otherwise the code looks fine. Cannot test it because nonlibc does not build for me:
```
building '/nix/store/mdsrsncbb5bqmmi15lim9lisrhix830p-nonlibc.drv'...
unpacking sources
unpacking source archive /nix/store/7fcx7brxc7ry7iw9v3369sr0p24f405z-nonlibc
source root is nonlibc
patching sources
configuring
pkgconfig: /nix/store/1g97qw2czbakl2crdkbgmqhsffmqfb7b-liburcu-0.10.1/lib/pkgconfig:/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/lib/pkgconfig:/nix/store/b46xsr24d671qymr5wbnyznka7y7v1wg-dpkg-1.19.0.5/lib/pkgconfig:/nix/store/p2vw003g0czpdpclbqsjjmcia11xci86-rpm-4.14.1-dev/lib/pkgconfig:/nix/store/n17a3q4npsvg7wvchf96ayg1a8dmk85y-popt-1.16/lib/pkgconfig:/nix/store/j20xyf0cbv81s5y1zc91wzwamkg7di0i-nss-3.38-dev/lib/pkgconfig:/nix/store/f28n054prjz3hrl4q773qfdgpp7jpiai-nspr-4.19-dev/lib/pkgconfig:/nix/store/97dgpgfsa3l0mh3ajld9p8wgkwbqnyxp-bzip2-1.0.6.0.1-dev/lib/pkgconfig:/nix/store/sk1bmar9nq013b2kn898lizljjlc8asz-libarchive-3.3.2-dev/lib/pkgconfig:/nix/store/v19c13n4zng6nyb844z5gxgn2wmp416x-elfutils-0.173/lib/pkgconfig
flags:  --buildtype=release -Ddep_type=shared
prefix: /nix/store/0qyqmaj9if48r0aaim7l1n496ijq8rb4-nonlibc
The Meson build system
Version: 0.46.1
Source dir: /build/nonlibc
Build dir: /build/nonlibc/build
Build type: native build
Project name: nonlibc
Native C compiler: clang (clang 5.0.2 "clang version 5.0.2 (tags/RELEASE_502/final)")
Build machine cpu family: x86_64
Build machine cpu: x86_64
Found pkg-config: /nix/store/5pb4a6hv8lc2vfr44ab4mhbljd500csw-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Native dependency liburcu found: YES 0.10.1
Configuring nonlibc.h using configuration
Program test_fnvsum.py found: YES (/build/nonlibc/util/test_fnvsum.py)
Program test_ncp.py found: YES (/build/nonlibc/util/test_ncp.py)
Program pandoc found: YES (/nix/store/c26qlmjm46c8ysc9b5nw0n9ss652fi2h-pandoc-2.2.1/bin/pandoc)
Build targets in project: 26
Found ninja-1.8.2 at /nix/store/m9mj2m6i0s6gs10sbvv2w9d05s73v9s3-ninja-1.8.2/bin/ninja
building
[1/69] Compiling C object 'lib/lib@@nonlibc@sha/hx2b.c.o'.
[2/69] Compiling C object 'lib/lib@@nonlibc@sha/fnv.c.o'.
[3/69] Compiling C object 'lib/lib@@nonlibc@sha/nmem.c.o'.
[4/69] Compiling C object 'lib/lib@@nonlibc@sha/b2hx.c.o'.
[5/69] Compiling C object 'lib/lib@@nonlibc@sha/npath.c.o'.
[6/69] Compiling C object 'lib/lib@@nonlibc@sha/pcg_rand.c.o'.
[7/69] Compiling C object 'lib/lib@@nonlibc@sha/lifo.c.o'.
[8/69] Compiling C object 'lib/lib@@nonlibc@sta/hx2b.c.o'.
[9/69] Compiling C object 'lib/lib@@nonlibc@sha/posigs.c.o'.
[10/69] Compiling C object 'lib/lib@@nonlibc@sha/nmem_linux.c.o'.
[11/69] Compiling C object 'lib/lib@@nonlibc@sta/b2hx.c.o'.
[12/69] Compiling C object 'lib/lib@@nonlibc@sta/fnv.c.o'.
[13/69] Compiling C object 'lib/lib@@nonlibc@sha/epoll_track.c.o'.
[14/69] Compiling C object 'lib/lib@@nonlibc@sta/nmem.c.o'.
[15/69] Compiling C object 'lib/lib@@nonlibc@sta/npath.c.o'.
[16/69] Compiling C object 'lib/lib@@nonlibc@sta/pcg_rand.c.o'.
[17/69] Compiling C object 'lib/lib@@nonlibc@sta/lifo.c.o'.
[18/69] Compiling C object 'lib/lib@@nonlibc@sta/posigs.c.o'.
[19/69] Linking target lib/libnonlibc.so.
[20/69] Compiling C object 'lib/lib@@nonlibc@sta/nmem_linux.c.o'.
[21/69] Compiling C object 'test/test@@atop_test_shared@exe/atop_test.c.o'.
[22/69] Compiling C object 'lib/lib@@nonlibc@sta/epoll_track.c.o'.
[23/69] Linking static target lib/libnonlibc.a.
[24/69] Compiling C object 'test/test@@atop_test_static@exe/atop_test.c.o'.
[25/69] Compiling C object 'test/test@@fnv_test_shared@exe/fnv_test.c.o'.
[26/69] Compiling C object 'test/test@@hex2bin2hex_test_shared@exe/hex2bin2hex_test.c.o'.
[27/69] Compiling C object 'test/test@@fnv_test_static@exe/fnv_test.c.o'.
[28/69] Compiling C object 'test/test@@hex2bin2hex_test_static@exe/hex2bin2hex_test.c.o'.
[29/69] Linking target test/atop_test_static.
[30/69] Compiling C object 'test/test@@lifo_test_shared@exe/lifo_test.c.o'.
[31/69] Compiling C object 'test/test@@lifo_test_static@exe/lifo_test.c.o'.
[32/69] Linking target test/fnv_test_static.
[33/69] Linking target test/hex2bin2hex_test_static.
[34/69] Compiling C object 'test/test@@nlc_urand_test_shared@exe/nlc_urand_test.c.o'.
[35/69] Compiling C object 'test/test@@nlc_urand_test_static@exe/nlc_urand_test.c.o'.
[36/69] Linking target test/lifo_test_static.
[37/69] Generating symbol file 'lib/lib@@nonlibc@sha/libnonlibc.so.symbols'.
[38/69] Compiling C object 'test/test@@nmath_test_shared@exe/nmath_test.c.o'.
[39/69] Compiling C object 'test/test@@nmath_test_static@exe/nmath_test.c.o'.
[40/69] Linking target test/nlc_urand_test_static.
[41/69] Compiling C object 'test/test@@npath_test_shared@exe/npath_test.c.o'.
[42/69] Linking target test/atop_test_shared.
[43/69] Compiling C object 'test/test@@npath_test_static@exe/npath_test.c.o'.
[44/69] Linking target test/hex2bin2hex_test_shared.
[45/69] Linking target test/fnv_test_shared.
[46/69] Linking target test/lifo_test_shared.
[47/69] Linking target test/nlc_urand_test_shared.
[48/69] Linking target test/nmath_test_static.
[49/69] Linking target test/nmath_test_shared.
[50/69] Linking target test/npath_test_static.
[51/69] Linking target test/npath_test_shared.
[52/69] Compiling C object 'test/test@@pcg_rand_test_static@exe/pcg_rand_test.c.o'.
[53/69] Compiling C object 'test/test@@pcg_rand_test_shared@exe/pcg_rand_test.c.o'.
[54/69] Compiling C object 'test/test@@zed_dbg_test_shared@exe/zed_dbg_test.c.o'.
[55/69] Compiling C object 'test/test@@zed_dbg_test_static@exe/zed_dbg_test.c.o'.
[56/69] Linking target test/pcg_rand_test_static.
[57/69] Compiling C object 'test/test@@epoll_track_test_shared@exe/epoll_track_test.c.o'.
[58/69] Linking target test/pcg_rand_test_shared.
[59/69] Compiling C object 'test/test@@epoll_track_test_static@exe/epoll_track_test.c.o'.
[60/69] Linking target test/zed_dbg_test_shared.
[61/69] Compiling C object 'util/util@@fnvsum@exe/fnvsum.c.o'.
[62/69] Linking target test/epoll_track_test_shared.
[63/69] Linking target test/zed_dbg_test_static.
[64/69] Linking target test/epoll_track_test_static.
[65/69] Compiling C object 'util/util@@ncp@exe/ncp.c.o'.
[66/69] Linking target util/fnvsum.
[67/69] Linking target util/ncp.
[68/69] Generating man fnvsum with a meson_exe.py custom command.
[69/69] Generating man ncp with a meson_exe.py custom command.
running tests
[0/1] Running all tests.
 1/22 atop test (shared)                      OK       0.02 s
 2/22 atop test (static)                      OK       0.02 s
 3/22 fnv test (shared)                       OK       0.02 s
 4/22 fnv test (static)                       OK       0.03 s
 5/22 hex2bin2hex test (shared)               OK       0.01 s
 6/22 hex2bin2hex test (static)               OK       0.00 s
 7/22 lifo test (shared)                      OK       1.67 s
 8/22 lifo test (static)                      OK       1.67 s
 9/22 nlc urand test (shared)                 OK       1.18 s
10/22 nlc urand test (static)                 OK       1.16 s
11/22 nmath test (shared)                     OK       0.01 s
12/22 nmath test (static)                     OK       0.02 s
13/22 npath test (shared)                     OK       0.01 s
14/22 npath test (static)                     OK       0.01 s
15/22 pcg rand test (shared)                  OK       0.47 s
16/22 pcg rand test (static)                  OK       0.33 s
17/22 zed dbg test (shared)                   OK       0.01 s
18/22 zed dbg test (static)                   OK       0.01 s
19/22 epoll track test (shared)               OK       0.05 s
20/22 epoll track test (static)               OK       0.05 s
Traceback (most recent call last):
  File "/nix/store/dby8969lmx2n5pj209qxzsa1x79qhhy5-meson-0.46.1/bin/meson", line 27, in <module>
    sys.exit(main())
  File "/nix/store/dby8969lmx2n5pj209qxzsa1x79qhhy5-meson-0.46.1/bin/meson", line 24, in main
    return mesonmain.run(sys.argv[1:], launcher)
  File "/nix/store/dby8969lmx2n5pj209qxzsa1x79qhhy5-meson-0.46.1/lib/python3.6/site-packages/mesonbuild/mesonmain.py", line 290, in run
    return mtest.run(remaining_args)
  File "/nix/store/dby8969lmx2n5pj209qxzsa1x79qhhy5-meson-0.46.1/lib/python3.6/site-packages/mesonbuild/mtest.py", line 712, in run
    return th.doit()
  File "/nix/store/dby8969lmx2n5pj209qxzsa1x79qhhy5-meson-0.46.1/lib/python3.6/site-packages/mesonbuild/mtest.py", line 463, in doit
    self.run_tests(tests)
  File "/nix/store/dby8969lmx2n5pj209qxzsa1x79qhhy5-meson-0.46.1/lib/python3.6/site-packages/mesonbuild/mtest.py", line 621, in run_tests
    self.drain_futures(futures)
  File "/nix/store/dby8969lmx2n5pj209qxzsa1x79qhhy5-meson-0.46.1/lib/python3.6/site-packages/mesonbuild/mtest.py", line 637, in drain_futures
    self.process_test_result(result.result())
  File "/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/lib/python3.6/concurrent/futures/_base.py", line 425, in result
    return self.__get_result()
  File "/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/lib/python3.6/concurrent/futures/_base.py", line 384, in __get_result
    raise self._exception
  File "/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/lib/python3.6/concurrent/futures/thread.py", line 56, in run
    result = self.fn(*self.args, **self.kwargs)
  File "/nix/store/dby8969lmx2n5pj209qxzsa1x79qhhy5-meson-0.46.1/lib/python3.6/site-packages/mesonbuild/mtest.py", line 232, in run
    return self._run_cmd(wrap + cmd + self.test.cmd_args + self.options.test_args)
  File "/nix/store/dby8969lmx2n5pj209qxzsa1x79qhhy5-meson-0.46.1/lib/python3.6/site-packages/mesonbuild/mtest.py", line 276, in _run_cmd
    preexec_fn=preexec_fn if not is_windows() else None)
  File "/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/lib/python3.6/subprocess.py", line 709, in __init__
    restore_signals, start_new_session)
  File "/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/lib/python3.6/subprocess.py", line 1344, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: '/build/nonlibc/util/test_fnvsum.py': '/build/nonlibc/util/test_fnvsum.py'
FAILED: meson-test
/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/bin/python3.6m -u /nix/store/dby8969lmx2n5pj209qxzsa1x79qhhy5-meson-0.46.1/bin/meson test --no-rebuild --print-errorlogs
ninja: build stopped: subcommand failed.
builder for '/nix/store/mdsrsncbb5bqmmi15lim9lisrhix830p-nonlibc.drv' failed with exit code 1

```
