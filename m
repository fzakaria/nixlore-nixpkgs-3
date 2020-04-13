From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting Python Extensions to GDB
Date: Mon, 13 Apr 2020 22:12:36 +0000
Message-ID: <48809.c613122971@nixpkgs.nixlore.dev>
In-Reply-To: <48809@nixpkgs.nixlore.dev>
References: <48809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48809#issuecomment-613122971
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to package this somehow at some point, but here is the link because I always forget how to get there - despite my note above.
https://github.com/python/cpython/blob/7bf069b6110278102c8f4719975a5eb5a5af25f9/Tools/gdb/libpython.py

Note also it needs a python with debug symbols but `nix-shell -p "(enableDebugging python37)"` or such, works.
It's so good...
```
[LWP 22238 exited]

Thread 1 "python" received signal SIGSEGV, Segmentation fault.
0x00007fffeca0919d in clang_getCursorTLSKind () from /nix/store/bwnavb2jpbxz3nzkqa7pjjflfb4261hr-clang-10.0.0-lib/lib/libclang.so
(gdb) py-bt
Traceback (most recent call first):
  File "bindings/python/clang/cindex.py", line 1593, in tls_kind
    self._tls_kind = conf.lib.clang_getCursorTLSKind(self)
  <built-in method getattr of module object at remote 0x7fffefe07d10>
  File "pyclasvi.py", line 968, in _add_attr
    attrData = getattr(obj, attrName)
  File "pyclasvi.py", line 1132, in _add_obj
    res = self._add_attr(objStack, attrName, subFoldNode)
  File "pyclasvi.py", line 1150, in set_cursor
    self._add_obj([c], self.foldTree.get_root())
  File "pyclasvi.py", line 1549, in _set_active_cursor
    self.cursorOutputFrame.set_cursor(cursor)
  File "pyclasvi.py", line 1539, in _on_cursor_selection
    self._set_active_cursor(curCursor)
  File "pyclasvi.py", line 507, in _on_selection
    self.selectCmd()
  File "/nix/store/85a6mbc69gdvk65h0k6zq92snv4c4dqw-python3-3.7.7/lib/python3.7/tkinter/__init__.py", line 1705, in __call__
    return self.func(*args)
  File "/nix/store/85a6mbc69gdvk65h0k6zq92snv4c4dqw-python3-3.7.7/lib/python3.7/tkinter/__init__.py", line 1283, in mainloop
    self.tk.mainloop(n)
  File "pyclasvi.py", line 1808, in main
    app.mainloop()
  File "pyclasvi.py", line 1811, in <module>
    main()
```
