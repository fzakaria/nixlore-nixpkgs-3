From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tkinter problem on darwin
Date: Sat, 08 Oct 2016 21:36:52 +0000
Message-ID: <10667.c252449792@nixpkgs.nixlore.dev>
In-Reply-To: <10667@nixpkgs.nixlore.dev>
References: <10667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10667#issuecomment-252449792
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh thanks.

simple example with python3 also fails:
```
#! /usr/bin/env nix-shell
#! nix-shell -i python3 -p python3

import tkinter
top = tkinter.Tk()
top.mainloop()
```
```
imac:Python davidak$ ./guitest.py
Traceback (most recent call last):
  File "./guitest.py", line 6, in <module>
    import tkinter
  File "/nix/store/gzsbc240vkz13z5wypmlkm2kh1gmw1f6-python3-3.5.2/lib/python3.5/tkinter/__init__.py", line 35, in <module>
    import _tkinter # If this fails your Python may not be configured for Tk
ImportError: No module named '_tkinter'
```
build of python-tkinter-2.7.12 still fails:
```
creating Modules/Setup
creating Modules/Setup.local
creating Makefile
building
running build_ext
sh: file: command not found
building '_tkinter' extension
creating build/temp.macosx-10.7-x86_64-2.7/private
creating build/temp.macosx-10.7-x86_64-2.7/private/var
creating build/temp.macosx-10.7-x86_64-2.7/private/var/folders
creating build/temp.macosx-10.7-x86_64-2.7/private/var/folders/fb
creating build/temp.macosx-10.7-x86_64-2.7/private/var/folders/fb/knpgn__s7_s20d_x1gsllflr0000gn
creating build/temp.macosx-10.7-x86_64-2.7/private/var/folders/fb/knpgn__s7_s20d_x1gsllflr0000gn/T
creating build/temp.macosx-10.7-x86_64-2.7/private/var/folders/fb/knpgn__s7_s20d_x1gsllflr0000gn/T/nix-build-python-tkinter-2.7.12.drv-0
creating build/temp.macosx-10.7-x86_64-2.7/private/var/folders/fb/knpgn__s7_s20d_x1gsllflr0000gn/T/nix-build-python-tkinter-2.7.12.drv-0/Python-2.7.12
creating build/temp.macosx-10.7-x86_64-2.7/private/var/folders/fb/knpgn__s7_s20d_x1gsllflr0000gn/T/nix-build-python-tkinter-2.7.12.drv-0/Python-2.7.12/Modules
clang -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -DWITH_APPINIT=1 -I/Library/Frameworks/Tcl.framework/Headers -I/Library/Frameworks/Tcl.framework/Versions/Current/PrivateHeaders -I/Library/Frameworks/Tk.framework/Headers -I/Library/Frameworks/Tk.framework/Versions/Current/PrivateHeaders -I/no-such-path/X11R6/include -I/nix/store/n3bdl0kg02d11qpww05bmhx68xq191ld-python-2.7.12/include -I. -IInclude -I./Include -I/nix/store/n3bdl0kg02d11qpww05bmhx68xq191ld-python-2.7.12/include/python2.7 -c /private/var/folders/fb/knpgn__s7_s20d_x1gsllflr0000gn/T/nix-build-python-tkinter-2.7.12.drv-0/Python-2.7.12/Modules/_tkinter.c -o build/temp.macosx-10.7-x86_64-2.7/private/var/folders/fb/knpgn__s7_s20d_x1gsllflr0000gn/T/nix-build-python-tkinter-2.7.12.drv-0/Python-2.7.12/Modules/_tkinter.o -framework Tk
clang-3.7: warning: -framework Tk: 'linker' input unused
clang-3.7: warning: argument unused during compilation: '-fno-strict-overflow'
/private/var/folders/fb/knpgn__s7_s20d_x1gsllflr0000gn/T/nix-build-python-tkinter-2.7.12.drv-0/Python-2.7.12/Modules/_tkinter.c:1178:38: warning: incompatible pointer types passing 'Py_UNICODE *' (aka 'unsigned int *') to parameter of type 'const Tcl_UniChar *' (aka 'const unsigned short *') [-Wincompatible-pointer-types]
            return Tcl_NewUnicodeObj(inbuf, size);
                                     ^~~~~
/nix/store/xqqg00f9z3p3f1iyasg8qfzr81vjnz1a-tcl-8.6.6/include/tclDecls.h:1103:55: note: passing argument to parameter 'unicode' here
EXTERN Tcl_Obj *        Tcl_NewUnicodeObj(const Tcl_UniChar *unicode,
                                                             ^
1 warning generated.
clang -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -DWITH_APPINIT=1 -I/Library/Frameworks/Tcl.framework/Headers -I/Library/Frameworks/Tcl.framework/Versions/Current/PrivateHeaders -I/Library/Frameworks/Tk.framework/Headers -I/Library/Frameworks/Tk.framework/Versions/Current/PrivateHeaders -I/no-such-path/X11R6/include -I/nix/store/n3bdl0kg02d11qpww05bmhx68xq191ld-python-2.7.12/include -I. -IInclude -I./Include -I/nix/store/n3bdl0kg02d11qpww05bmhx68xq191ld-python-2.7.12/include/python2.7 -c /private/var/folders/fb/knpgn__s7_s20d_x1gsllflr0000gn/T/nix-build-python-tkinter-2.7.12.drv-0/Python-2.7.12/Modules/tkappinit.c -o build/temp.macosx-10.7-x86_64-2.7/private/var/folders/fb/knpgn__s7_s20d_x1gsllflr0000gn/T/nix-build-python-tkinter-2.7.12.drv-0/Python-2.7.12/Modules/tkappinit.o -framework Tk
clang-3.7: warning: -framework Tk: 'linker' input unused
clang-3.7: warning: argument unused during compilation: '-fno-strict-overflow'
creating build/lib.macosx-10.7-x86_64-2.7
clang -bundle -undefined dynamic_lookup build/temp.macosx-10.7-x86_64-2.7/private/var/folders/fb/knpgn__s7_s20d_x1gsllflr0000gn/T/nix-build-python-tkinter-2.7.12.drv-0/Python-2.7.12/Modules/_tkinter.o build/temp.macosx-10.7-x86_64-2.7/private/var/folders/fb/knpgn__s7_s20d_x1gsllflr0000gn/T/nix-build-python-tkinter-2.7.12.drv-0/Python-2.7.12/Modules/tkappinit.o -L/nix/store/n3bdl0kg02d11qpww05bmhx68xq191ld-python-2.7.12/lib -o build/lib.macosx-10.7-x86_64-2.7/_tkinter.so -framework Tcl -framework Tk
ld: warning: directory not found for option '-L/nix/store/a8gicd4d85bc5j73s6rs601v5fga6yja-xlibs-wrapper/lib'
ld: framework not found Tcl
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)

Python build finished, but the necessary bits to build these modules were not found:
_bsddb     _curses    _curses_panel
_sqlite3   _ssl       bsddb185
bz2        dbm        dl
gdbm       imageop    linuxaudiodev
nis        ossaudiodev   readline
spwd       sunaudiodev   zlib
To find the necessary bits, look in setup.py in detect_modules() for the module's name.


Failed to build these modules:
_tkinter

installing
cp: missing destination file operand after '/nix/store/m10dzar03bpksqm6w1wmj7bl6s520r25-python-tkinter-2.7.12/lib/python2.7/site-packages/'
Try 'cp --help' for more information.
builder for ‘/nix/store/jcp1r9xvz8bj2hvwk4qvklzi5szq2pr4-python-tkinter-2.7.12.drv’ failed with exit code 1
error: build of ‘/nix/store/jcp1r9xvz8bj2hvwk4qvklzi5szq2pr4-python-tkinter-2.7.12.drv’ failed
```
on master (nixpkgs-17.03pre93141.e3deccc)
