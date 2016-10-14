From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird doesn't start with grsecurity enabled
Date: Fri, 14 Oct 2016 09:12:23 +0000
Message-ID: <19403.c253748964@nixpkgs.nixlore.dev>
In-Reply-To: <19403@nixpkgs.nixlore.dev>
References: <19403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19403#issuecomment-253748964
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build with the hardened kernel : the build failed.
```
[...]
77:16.35 We know it took a while, but your build finally finished successfully!
To view resource usage of the build, run |mach resource-usage|.
To take your build for a test drive, run: |mach run|
glibPreInstallPhase
installing
 0:01.35 /nix/store/zyg42aqgxxr289qh6dsbg3m9643c65v8-gnumake-4.2.1/bin/make -C . -j1 -s -w install
 0:01.37 make: Entering directory '/tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/objdir'
 0:01.41 make[1]: Entering directory '/tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/objdir/mail/installer'
 0:12.86 Executing /tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/objdir/dist/bin/xpcshell -g /tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/objdir/dist/bin/ -a /tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/objdir/dist/bin/ -f /tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/mozilla/toolkit/mozapps/installer/precompile_cache.js -e precompile_startupcache("resource://gre/");
 0:15.27 out of memory
 0:15.27 Assertion failure: [unhandlable oom] OOM in createJitRuntime, at /tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/mozilla/js/src/jscntxt.cpp:1228
 0:15.28 Traceback (most recent call last):
 0:15.28   File "/tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/mozilla/toolkit/mozapps/installer/packager.py", line 406, in <module>
 0:15.28     main()
 0:15.28   File "/tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/mozilla/toolkit/mozapps/installer/packager.py", line 400, in main
 0:15.28     args.source, gre_path, base)
 0:15.28   File "/tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/mozilla/toolkit/mozapps/installer/packager.py", line 161, in precompile_cache
 0:15.28     errors.fatal('Error while running startup cache precompilation')
 0:15.28   File "/tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/mozilla/python/mozbuild/mozpack/errors.py", line 103, in fatal
 0:15.36     self._handle(self.FATAL, msg)
 0:15.36   File "/tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/mozilla/python/mozbuild/mozpack/errors.py", line 98, in _handle
 0:15.36     raise ErrorMessage(msg)
 0:15.36 mozpack.errors.ErrorMessage: Error: Error while running startup cache precompilation
 0:15.38 make[1]: *** [/tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/mozilla/toolkit/mozapps/installer/packager.mk:41: stage-package] Error 1
 0:15.38 make[1]: Leaving directory '/tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/objdir/mail/installer'
 0:15.38 make: *** [/tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/mozilla/../mail/build.mk:19: install] Error 2
 0:15.38 make: Leaving directory '/tmp/nix-build-thunderbird-45.3.0.drv-0/thunderbird-45.3.0/objdir'
builder for ‘/nix/store/blgj4gvzsg5056r41jm91cvwpdrhsznx-thunderbird-45.3.0.drv’ failed with exit code 2
error: build of ‘/nix/store/blgj4gvzsg5056r41jm91cvwpdrhsznx-thunderbird-45.3.0.drv’ failed
```
