From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Mon, 15 Aug 2016 02:25:58 +0000
Message-ID: <12895.c239717035@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-239717035
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More information to `python35Packages.ptyprocess`, not sure if failing due to `python` or due to `python35Packages.ptyprocess`, possibly turning off hardening flags with `buildPythonPackage` does not work properly:
```
test_preexec (tests.test_preexec_fn.PreexecFns) ... 
Program received signal SIGSEGV, Segmentation fault.
0x0000000000000000 in ?? ()
(gdb) bt
#0  0x0000000000000000 in ?? ()
#1  0x00007ffff6e4350e in forkpty () from /nix/store/szq6dgq4b7fsa8p85sfs5njfly4a5000-glibc-2.23/lib/libutil.so.1
#2  0x00007ffff7a77263 in os_forkpty ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#3  0x00007ffff7a3126c in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#4  0x00007ffff7a30ec7 in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#5  0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#6  0x00007ffff7a2fb1f in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#7  0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#8  0x00007ffff7a2fb1f in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#9  0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#10 0x00007ffff7a329d3 in PyEval_EvalCodeEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#11 0x00007ffff799c8b5 in function_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#12 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#13 0x00007ffff7a2c250 in PyEval_EvalFrameEx ()
---Type <return> to continue, or q <return> to quit---
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#14 0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#15 0x00007ffff7a329d3 in PyEval_EvalCodeEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#16 0x00007ffff799c7c8 in function_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#17 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#18 0x00007ffff79883b4 in method_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#19 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#20 0x00007ffff79ce900 in slot_tp_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#21 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#22 0x00007ffff7a2b1ec in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#23 0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#24 0x00007ffff7a329d3 in PyEval_EvalCodeEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#25 0x00007ffff799c8b5 in function_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
---Type <return> to continue, or q <return> to quit---
#26 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#27 0x00007ffff7a2c250 in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#28 0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#29 0x00007ffff7a329d3 in PyEval_EvalCodeEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#30 0x00007ffff799c7c8 in function_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#31 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#32 0x00007ffff79883b4 in method_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#33 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#34 0x00007ffff79ce900 in slot_tp_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#35 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#36 0x00007ffff7a2b1ec in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#37 0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#38 0x00007ffff7a329d3 in PyEval_EvalCodeEx ()
---Type <return> to continue, or q <return> to quit---
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#39 0x00007ffff799c8b5 in function_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#40 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#41 0x00007ffff7a2c250 in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#42 0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#43 0x00007ffff7a329d3 in PyEval_EvalCodeEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#44 0x00007ffff799c7c8 in function_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#45 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#46 0x00007ffff79883b4 in method_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#47 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#48 0x00007ffff79ce900 in slot_tp_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#49 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#50 0x00007ffff7a2b1ec in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
---Type <return> to continue, or q <return> to quit---
#51 0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#52 0x00007ffff7a329d3 in PyEval_EvalCodeEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#53 0x00007ffff799c8b5 in function_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#54 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#55 0x00007ffff7a2c250 in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#56 0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#57 0x00007ffff7a329d3 in PyEval_EvalCodeEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#58 0x00007ffff799c7c8 in function_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#59 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#60 0x00007ffff79883b4 in method_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#61 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#62 0x00007ffff79ce900 in slot_tp_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#63 0x00007ffff79716ca in PyObject_Call ()
---Type <return> to continue, or q <return> to quit---
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#64 0x00007ffff7a2b1ec in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#65 0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#66 0x00007ffff7a329d3 in PyEval_EvalCodeEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#67 0x00007ffff799c8b5 in function_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#68 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#69 0x00007ffff7a2c250 in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#70 0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#71 0x00007ffff7a329d3 in PyEval_EvalCodeEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#72 0x00007ffff799c7c8 in function_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#73 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#74 0x00007ffff79883b4 in method_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#75 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
---Type <return> to continue, or q <return> to quit---
#76 0x00007ffff79ce900 in slot_tp_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#77 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#78 0x00007ffff7a2b1ec in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#79 0x00007ffff7a30ec7 in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#80 0x00007ffff7a30ec7 in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#81 0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#82 0x00007ffff7a329d3 in PyEval_EvalCodeEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#83 0x00007ffff799c8b5 in function_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#84 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#85 0x00007ffff79883b4 in method_call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#86 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#87 0x00007ffff79ce5d0 in slot_tp_init ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#88 0x00007ffff79cc946 in type_call ()
---Type <return> to continue, or q <return> to quit---
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#89 0x00007ffff79716ca in PyObject_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#90 0x00007ffff7a2b1ec in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#91 0x00007ffff7a30ec7 in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#92 0x00007ffff7a30ec7 in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#93 0x00007ffff7a30ec7 in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#94 0x00007ffff7a30ec7 in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#95 0x00007ffff7a30ec7 in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#96 0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#97 0x00007ffff7a2fb1f in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#98 0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#99 0x00007ffff7a329d3 in PyEval_EvalCodeEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#100 0x00007ffff7a329fb in PyEval_EvalCode ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
---Type <return> to continue, or q <return> to quit---
#101 0x00007ffff7a26d7d in builtin_exec ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#102 0x00007ffff79b90c9 in PyCFunction_Call ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#103 0x00007ffff7a315b3 in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#104 0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#105 0x00007ffff7a329d3 in PyEval_EvalCodeEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#106 0x00007ffff7a329fb in PyEval_EvalCode ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#107 0x00007ffff7a518c4 in run_mod ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#108 0x00007ffff7a53e05 in PyRun_FileExFlags ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#109 0x00007ffff7a53f76 in PyRun_SimpleFileExFlags ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#110 0x00007ffff7a6afd4 in Py_Main ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#111 0x0000000000400cd7 in main ()
```
**EDIT**
After digging through the code, minimal reproduction:
```
[nix-shell:~/dev/nixpkgs/Python-3.5.2]$ gdb python3
Reading symbols from python3...(no debugging symbols found)...done.
(gdb) run
Starting program: /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/bin/python3 
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/szq6dgq4b7fsa8p85sfs5njfly4a5000-glibc-2.23/lib/libthread_db.so.1".
Python 3.5.2 (default, Jun 25 2016, 21:38:40) 
[GCC 5.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import pty
>>> pty.fork()

Program received signal SIGSEGV, Segmentation fault.
0x0000000000000000 in ?? ()
(gdb) bt
#0  0x0000000000000000 in ?? ()
#1  0x00007ffff6e4350e in forkpty () from /nix/store/szq6dgq4b7fsa8p85sfs5njfly4a5000-glibc-2.23/lib/libutil.so.1
#2  0x00007ffff7a77263 in os_forkpty ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#3  0x00007ffff7a3126c in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#4  0x00007ffff7a30ec7 in PyEval_EvalFrameEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#5  0x00007ffff7a328f2 in _PyEval_EvalCodeWithName ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#6  0x00007ffff7a329d3 in PyEval_EvalCodeEx ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#7  0x00007ffff7a329fb in PyEval_EvalCode ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#8  0x00007ffff7a518c4 in run_mod ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#9  0x00007ffff7a53962 in PyRun_InteractiveOneObject ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#10 0x00007ffff7a53c1e in PyRun_InteractiveLoopFlags ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#11 0x00007ffff7a543ae in PyRun_AnyFileExFlags ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#12 0x00007ffff7a6ae38 in Py_Main ()
   from /nix/store/8vdmddn7gdw1644c12dl80cjm1hfrjxi-python3-3.5.2/lib/libpython3.5m.so.1.0
#13 0x0000000000400cd7 in main ()
(gdb) 
```
