From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strange issue with multiple outputs on gfortran (and maybe others?) in Darwin
Date: Wed, 22 Mar 2017 02:06:41 +0000
Message-ID: <24197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24197
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a recent commit (not in master yet but not changing anything that I'd expect to affect this):

```bash
$ nix-build -A gfortran # the wrapper, as epected
/nix/store/aldi3i1bgc6hfb57rp4ws8yv44kphm67-gfortran-wrapper-5.4.0

$ ls -al $(nix-build -A gfortran.cc)/lib
total 22896
dr-xr-xr-x  49 copumpkin  wheel     1666 Dec 31  1969 .
dr-xr-xr-x   9 copumpkin  wheel      306 Dec 31  1969 ..
dr-xr-xr-x   3 copumpkin  wheel      102 Dec 31  1969 gcc
-r-xr-xr-x   1 copumpkin  wheel   458144 Dec 31  1969 libasan.2.dylib
lrwxr-xr-x   1 copumpkin  wheel       15 Dec 31  1969 libasan.dylib -> libasan.2.dylib
-r--r--r--   1 copumpkin  wheel      360 Dec 31  1969 libasan_preinit.o
-r-xr-xr-x   1 copumpkin  wheel    29768 Dec 31  1969 libatomic.1.dylib
-r--r--r--   1 copumpkin  wheel    68368 Dec 31  1969 libatomic.a
lrwxr-xr-x   1 copumpkin  wheel       17 Dec 31  1969 libatomic.dylib -> libatomic.1.dylib
-r--r--r--   1 copumpkin  wheel    60000 Dec 31  1969 libcc1.a
-r-xr-xr-x   1 copumpkin  wheel   140464 Dec 31  1969 libcilkrts.5.dylib
-r--r--r--   1 copumpkin  wheel   251264 Dec 31  1969 libcilkrts.a
lrwxr-xr-x   1 copumpkin  wheel       18 Dec 31  1969 libcilkrts.dylib -> libcilkrts.5.dylib
-r--r--r--   1 copumpkin  wheel      173 Dec 31  1969 libcilkrts.spec
-r--r--r--   1 copumpkin  wheel    12104 Dec 31  1969 libgcc_ext.10.4.dylib
-r--r--r--   1 copumpkin  wheel    11976 Dec 31  1969 libgcc_ext.10.5.dylib
-r--r--r--   1 copumpkin  wheel   136616 Dec 31  1969 libgcc_s.1.dylib
lrwxr-xr-x   1 copumpkin  wheel       16 Dec 31  1969 libgcc_s_ppc64.1.dylib -> libgcc_s.1.dylib
lrwxr-xr-x   1 copumpkin  wheel       16 Dec 31  1969 libgcc_s_x86_64.1.dylib -> libgcc_s.1.dylib
-r-xr-xr-x   1 copumpkin  wheel  1258552 Dec 31  1969 libgfortran.3.dylib
-r--r--r--   1 copumpkin  wheel  2119312 Dec 31  1969 libgfortran.a
lrwxr-xr-x   1 copumpkin  wheel       19 Dec 31  1969 libgfortran.dylib -> libgfortran.3.dylib
-r--r--r--   1 copumpkin  wheel      198 Dec 31  1969 libgfortran.spec
-r-xr-xr-x   1 copumpkin  wheel    10232 Dec 31  1969 libgomp-plugin-host_nonshm.1.dylib
lrwxr-xr-x   1 copumpkin  wheel       34 Dec 31  1969 libgomp-plugin-host_nonshm.dylib -> libgomp-plugin-host_nonshm.1.dylib
-r-xr-xr-x   1 copumpkin  wheel   137144 Dec 31  1969 libgomp.1.dylib
-r--r--r--   1 copumpkin  wheel   236608 Dec 31  1969 libgomp.a
lrwxr-xr-x   1 copumpkin  wheel       15 Dec 31  1969 libgomp.dylib -> libgomp.1.dylib
-r--r--r--   1 copumpkin  wheel      169 Dec 31  1969 libgomp.spec
-r-xr-xr-x   1 copumpkin  wheel   138148 Dec 31  1969 libitm.1.dylib
-r--r--r--   1 copumpkin  wheel   271848 Dec 31  1969 libitm.a
lrwxr-xr-x   1 copumpkin  wheel       14 Dec 31  1969 libitm.dylib -> libitm.1.dylib
-r--r--r--   1 copumpkin  wheel      162 Dec 31  1969 libitm.spec
-r-xr-xr-x   1 copumpkin  wheel   240336 Dec 31  1969 libquadmath.0.dylib
-r--r--r--   1 copumpkin  wheel   382264 Dec 31  1969 libquadmath.a
lrwxr-xr-x   1 copumpkin  wheel       19 Dec 31  1969 libquadmath.dylib -> libquadmath.0.dylib
-r--r--r--   1 copumpkin  wheel      290 Dec 31  1969 libsanitizer.spec
-r-xr-xr-x   1 copumpkin  wheel    14068 Dec 31  1969 libssp.0.dylib
-r--r--r--   1 copumpkin  wheel    16144 Dec 31  1969 libssp.a
lrwxr-xr-x   1 copumpkin  wheel       14 Dec 31  1969 libssp.dylib -> libssp.0.dylib
-r--r--r--   1 copumpkin  wheel      928 Dec 31  1969 libssp_nonshared.a
-r-xr-xr-x   1 copumpkin  wheel  1763180 Dec 31  1969 libstdc++.6.dylib
-r--r--r--   1 copumpkin  wheel  2983296 Dec 31  1969 libstdc++.a
-r--r--r--   1 copumpkin  wheel     2484 Dec 31  1969 libstdc++.a-gdb.py
lrwxr-xr-x   1 copumpkin  wheel       17 Dec 31  1969 libstdc++.dylib -> libstdc++.6.dylib
-r--r--r--   1 copumpkin  wheel   482440 Dec 31  1969 libstdc++fs.a
-r--r--r--   1 copumpkin  wheel   221064 Dec 31  1969 libsupc++.a
-r-xr-xr-x   1 copumpkin  wheel   150452 Dec 31  1969 libubsan.0.dylib
lrwxr-xr-x   1 copumpkin  wheel       16 Dec 31  1969 libubsan.dylib -> libubsan.0.dylib

$ ls -al $(nix-build -A gfortran.cc.lib)/lib
total 2136
dr-xr-xr-x  19 copumpkin  wheel      646 Dec 31  1969 .
dr-xr-xr-x   5 copumpkin  wheel      170 Dec 31  1969 ..
-r-xr-xr-x   1 copumpkin  wheel     1508 Dec 31  1969 libasan.la
-r-xr-xr-x   1 copumpkin  wheel     1002 Dec 31  1969 libatomic.la
-r-xr-xr-x   1 copumpkin  wheel  1026988 Dec 31  1969 libcc1.0.so
-r-xr-xr-x   1 copumpkin  wheel     1404 Dec 31  1969 libcc1.la
lrwxr-xr-x   1 copumpkin  wheel       11 Dec 31  1969 libcc1.so -> libcc1.0.so
-r-xr-xr-x   1 copumpkin  wheel     1449 Dec 31  1969 libcilkrts.la
-r-xr-xr-x   1 copumpkin  wheel     1093 Dec 31  1969 libgfortran.la
-r-xr-xr-x   1 copumpkin  wheel     1152 Dec 31  1969 libgomp-plugin-host_nonshm.la
-r-xr-xr-x   1 copumpkin  wheel      986 Dec 31  1969 libgomp.la
-r-xr-xr-x   1 copumpkin  wheel      975 Dec 31  1969 libitm.la
-r-xr-xr-x   1 copumpkin  wheel     1009 Dec 31  1969 libquadmath.la
-r-xr-xr-x   1 copumpkin  wheel      975 Dec 31  1969 libssp.la
-r-xr-xr-x   1 copumpkin  wheel      964 Dec 31  1969 libssp_nonshared.la
-r-xr-xr-x   1 copumpkin  wheel     1433 Dec 31  1969 libstdc++.la
-r-xr-xr-x   1 copumpkin  wheel     1384 Dec 31  1969 libstdc++fs.la
-r-xr-xr-x   1 copumpkin  wheel     1378 Dec 31  1969 libsupc++.la
-r-xr-xr-x   1 copumpkin  wheel     1513 Dec 31  1969 libubsan.la
```

So somehow the `lib` output only has a subset of the libraries we find in the main output? This breaks things with like e.g., https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/math/csdp/default.nix#L11, which add the _wrapper_ to the `buildInputs`, and the wrapper's flags hook only includes library paths from the `lib` output, so I don't get any of the dynamic libraries in my search path.

cc @vcunat and @vbgl (who reported this issue after my change to `gfortran` in https://github.com/NixOS/nixpkgs/pull/24152#issuecomment-288233256)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24197
