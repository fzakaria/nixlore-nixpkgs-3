From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.jinja2: disable tests on 32bit systems
Date: Mon, 24 Feb 2020 10:22:38 +0000
Message-ID: <80888.c590252693@nixpkgs.nixlore.dev>
In-Reply-To: <80888@nixpkgs.nixlore.dev>
References: <80888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80888#issuecomment-590252693
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to run the tests in gdb and got a backtrace:
```
Program received signal SIGSEGV, Segmentation fault.
0xf7ebe6bb in visit_decref ()
   from /nix/store/4kn3zpmb1j091lp95n63wwhsnjcbrw5g-python-2.7.17/lib/libpython2.7.so.1.0
(gdb) #0  0xf7ebe6bb in visit_decref ()
   from /nix/store/4kn3zpmb1j091lp95n63wwhsnjcbrw5g-python-2.7.17/lib/libpython2.7.so.1.0
#1  0xf7eb197d in tb_traverse ()
   from /nix/store/4kn3zpmb1j091lp95n63wwhsnjcbrw5g-python-2.7.17/lib/libpython2.7.so.1.0
#2  0xf7ebeab0 in collect ()
   from /nix/store/4kn3zpmb1j091lp95n63wwhsnjcbrw5g-python-2.7.17/lib/libpython2.7.so.1.0
#3  0xf7ebf93e in _PyObject_GC_Malloc ()
   from /nix/store/4kn3zpmb1j091lp95n63wwhsnjcbrw5g-python-2.7.17/lib/libpython2.7.so.1.0
#4  0xf7ebf99c in _PyObject_GC_New ()
   from /nix/store/4kn3zpmb1j091lp95n63wwhsnjcbrw5g-python-2.7.17/lib/libpython2.7.so.1.0
#5  0xf7e2f31b in tuple_iter ()
   from /nix/store/4kn3zpmb1j091lp95n63wwhsnjcbrw5g-python-2.7.17/lib/libpython2.7.so.1.0
#6  0xf7dd027a in PyObject_GetIter ()
   from /nix/store/4kn3zpmb1j091lp95n63wwhsnjcbrw5g-python-2.7.17/lib/libpython2.7.so.1.0
...
```

The test is really crashing the python 2.7 interpreter, specifically the garbage collector.
A crash should never happen in theory, unless you are doing something deliberately or running some C library. This is either a bug in python 2.7 or in some C code that's tricking the interpreter into freeing protected memory. This seems to be the only library around: [_speedups.c](https://github.com/pallets/markupsafe/blob/master/src/markupsafe/_speedups.c).
