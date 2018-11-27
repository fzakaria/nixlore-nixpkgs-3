From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spidermonkey_52 doesn't cross compile
Date: Tue, 27 Nov 2018 18:54:37 +0000
Message-ID: <51134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51134
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
 9915 these derivations will be built:
 9916   /nix/store/is6ydjhpkbnan086v5hrgwdp4x33pnks-spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf.drv
 9917 building '/nix/store/is6ydjhpkbnan086v5hrgwdp4x33pnks-spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf.drv'...
 9918 unpacking sources
 9919 unpacking source archive /nix/store/frbpzhpy3kd4ry3pdrlivk80xfyc5jhl-firefox-52.9.0esr.source.tar.xz
 9920 source root is firefox-52.9.0esr
 9921 setting SOURCE_DATE_EPOCH to timestamp 1529607259 of file firefox-52.9.0esr/sourcestamp.txt
 9922 patching sources
 9923 applying patch /nix/store/sygypj8py0wmg6rpjj0689fjcgbjflpr-mozjs52-disable-mozglue.patch
 9924 patching file js/src/old-configure.in
 9925 patching file mozglue/build/moz.build
 9926 updateAutotoolsGnuConfigScriptsPhase
 9927 Updating Autotools / GNU config script to a newer upstream version: ./build/autoconf/config.sub
 9928 Updating Autotools / GNU config script to a newer upstream version: ./js/src/ctypes/libffi/config.sub
 9929 Updating Autotools / GNU config script to a newer upstream version: ./modules/freetype2/builds/unix/config.sub
 9930 Updating Autotools / GNU config script to a newer upstream version: ./intl/icu/source/config.sub
 9931 Updating Autotools / GNU config script to a newer upstream version: ./toolkit/crashreporter/google-breakpad/autotools/config.sub
 9932 Updating Autotools / GNU config script to a newer upstream version: ./nsprpub/build/autoconf/config.sub
 9933 Updating Autotools / GNU config script to a newer upstream version: ./ipc/chromium/src/third_party/libevent/config.sub
 9934 Updating Autotools / GNU config script to a newer upstream version: ./memory/jemalloc/src/build-aux/config.sub
 9935 Updating Autotools / GNU config script to a newer upstream version: ./build/autoconf/config.guess
 9936 Updating Autotools / GNU config script to a newer upstream version: ./js/src/ctypes/libffi/config.guess
 9937 Updating Autotools / GNU config script to a newer upstream version: ./modules/freetype2/builds/unix/config.guess
 9938 Updating Autotools / GNU config script to a newer upstream version: ./intl/icu/source/config.guess
 9939 Updating Autotools / GNU config script to a newer upstream version: ./toolkit/crashreporter/google-breakpad/autotools/config.guess
 9940 Updating Autotools / GNU config script to a newer upstream version: ./nsprpub/build/autoconf/config.guess
 9941 Updating Autotools / GNU config script to a newer upstream version: ./ipc/chromium/src/third_party/libevent/config.guess
 9942 Updating Autotools / GNU config script to a newer upstream version: ./memory/jemalloc/src/build-aux/config.guess
 9943 configuring
 9944 fixing libtool script ./ctypes/libffi/ltmain.sh
 9945 configure flags: --prefix=/nix/store/4wy3i41gv360n1grnx7wipp88nh6r7cc-spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf --with-system-nspr --with-system-zlib --with-system-icu --with-intl-api --enable-readline --enable-shared-js --\
      build=x86_64-unknown-linux-gnu --host=armv7l-unknown-linux-gnueabihf --includedir=/nix/store/w980pzix89040x8shxv44ylvr5infmj2-spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf-dev/include
 9946 Creating Python environment
 9947 Traceback (most recent call last):
 9948   File "./../../configure.py", line 107, in <module>
 9949     sys.exit(main(sys.argv))
 9950   File "./../../configure.py", line 26, in main
 9951     sandbox.run(os.path.join(os.path.dirname(__file__), 'moz.configure'))
 9952   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/configure/__init__.py", line 334, in run
 9953     self.include_file(path)
 9954   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/configure/__init__.py", line 325, in include_file
 9955     exec_(code, self)
 9956   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/util.py", line 59, in exec_
 9957     exec(object, globals, locals)
 9958   File "/build/firefox-52.9.0esr/moz.configure", line 7, in <module>
 9959     include('build/moz.configure/init.configure')
 9960   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/configure/__init__.py", line 627, in include_impl
 9961     self.include_file(what)
 9962   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/configure/__init__.py", line 325, in include_file
 9963     exec_(code, self)
 9964   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/util.py", line 59, in exec_
 9965     exec(object, globals, locals)
 9966   File "/build/firefox-52.9.0esr/build/moz.configure/init.configure", line 137, in <module>
 9967     @imports('distutils.sysconfig')
 9968   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/configure/__init__.py", line 610, in decorator
 9969     depends = DependsFunction(self, func, dependencies, when=when)
 9970   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/configure/__init__.py", line 69, in __init__
 9971     sandbox._value_for(self)
 9972   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/configure/__init__.py", line 406, in _value_for
 9973     return self._value_for_depends(obj, need_help_dependency)
 9974   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/util.py", line 925, in method_call
 9975     cache[args] = self.func(instance, *args)
 9976   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/configure/__init__.py", line 416, in _value_for_depends
 9977     return obj.result
 9978   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/util.py", line 943, in __get__
 9979     setattr(instance, name, self.func(instance))
 9980   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/configure/__init__.py", line 90, in result
  9981     return self.func(*resolved_args)
  9982   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/configure/__init__.py", line 932, in wrapped
  9983     return new_func(*args, **kwargs)
  9984   File "/build/firefox-52.9.0esr/build/moz.configure/init.configure", line 184, in virtualenv_python
  9985     manager.build(python)
  9986   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/virtualenv.py", line 439, in build
  9987     self.create(python)
  9988   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/virtualenv.py", line 199, in create
  9989     result = self._log_process_output(args, env=env)
  9990   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/virtualenv.py", line 174, in _log_process_output
  9991     stderr=subprocess.STDOUT, **kwargs)
  9992   File "/nix/store/h8i5qadlm6vfxayiizyk37k7f2m1a4h1-python-2.7.15/lib/python2.7/subprocess.py", line 394, in __init__
  9993     errread, errwrite)
  9994   File "/nix/store/h8i5qadlm6vfxayiizyk37k7f2m1a4h1-python-2.7.15/lib/python2.7/subprocess.py", line 1047, in _execute_child
  9995     raise child_exception
  9996 OSError: [Errno 8] Exec format error
  9997 builder for '/nix/store/is6ydjhpkbnan086v5hrgwdp4x33pnks-spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1
  9998 error: build of '/nix/store/is6ydjhpkbnan086v5hrgwdp4x33pnks-spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf.drv' failed
```
### Steps to reproduce
```
  9996 [void@fermat:~/pi]$ cat ./spidermonkey.sh
  9997 #!/bin/sh
  9998 nix-build -I nixpkgs=/home/void/nixpkgs -E 'let t1 = import <nixpkgs> {}; in let pkgs = import <nixpkgs> { crossSystem = t1.lib.systems.examples.armv7l-hf-multiplatform // { system = "armv7l-linux"; }; }; in pkgs.spidermonkey_52 ' \
       --show-trace
  9999 

```
I'm on staging. I believe this is very similar to https://github.com/NixOS/nixpkgs/issues/50925 . Any Mozilla folks willing to help?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51134
