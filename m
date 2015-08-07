From: "ku1ik" <ku1ik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: weechat fails to build on OS X
Date: Fri, 07 Aug 2015 09:24:44 +0000
Message-ID: <9156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9156
X-GitHub-Login: ku1ik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried installing WeeChat on OS X with `nix-env -i weechat` and I got this:

```
[ 67%] Building C object src/plugins/python/CMakeFiles/python.dir/weechat-python.o
[ 67%] Building C object src/plugins/python/CMakeFiles/python.dir/weechat-python-api.o
Linking C shared module python.so
Undefined symbols for architecture x86_64:
  "_PyUnicodeUCS4_AsUTF8String", referenced from:
      _weechat_python_unicode_to_string in weechat-python.o
      _weechat_python_dict_to_hashtable in weechat-python.o
      _weechat_python_exec in weechat-python.o
  "_PyUnicodeUCS4_FromString", referenced from:
      _weechat_python_init_module_weechat in weechat-python.o
ld: symbol(s) not found for architecture x86_64
clang-3.6: error: linker command failed with exit code 1 (use -v to see invocation)
src/plugins/python/CMakeFiles/python.dir/build.make:111: recipe for target 'src/plugins/python/python.so' failed
make[2]: *** [src/plugins/python/python.so] Error 1
CMakeFiles/Makefile2:895: recipe for target 'src/plugins/python/CMakeFiles/python.dir/all' failed
make[1]: *** [src/plugins/python/CMakeFiles/python.dir/all] Error 2
Makefile:136: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/z3lqpc773yab38bkcjb2kmm9s1paqld6-weechat-1.2.drv’ failed with exit code 2
error: build of ‘/nix/store/z3lqpc773yab38bkcjb2kmm9s1paqld6-weechat-1.2.drv’ failed
```

That's on OS X 10.10, nix 1.9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9156
