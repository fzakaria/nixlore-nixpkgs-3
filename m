From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spidermonkey_52 doesn't cross compile
Date: Tue, 04 Dec 2018 19:48:42 +0000
Message-ID: <51134.c444233407@nixpkgs.nixlore.dev>
In-Reply-To: <51134@nixpkgs.nixlore.dev>
References: <51134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51134#issuecomment-444233407
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar replcng python2 from buildPackages I get the following:
```
  9943 
  9944 [void@fermat:~/pi]$ sh ./spidermonkey.sh
  9945 these derivations will be built:
  9946   /nix/store/ji3izg5dpr3b2dzv8033crfjzb53nlhg-spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf.drv
  9947 building '/nix/store/ji3izg5dpr3b2dzv8033crfjzb53nlhg-spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf.drv'...
  9948 unpacking sources
  9949 unpacking source archive /nix/store/frbpzhpy3kd4ry3pdrlivk80xfyc5jhl-firefox-52.9.0esr.source.tar.xz
  9950 source root is firefox-52.9.0esr
  9951 setting SOURCE_DATE_EPOCH to timestamp 1529607259 of file firefox-52.9.0esr/sourcestamp.txt
  9952 patching sources
  9953 applying patch /nix/store/sygypj8py0wmg6rpjj0689fjcgbjflpr-mozjs52-disable-mozglue.patch
  9954 patching file js/src/old-configure.in
  9955 patching file mozglue/build/moz.build
  9956 updateAutotoolsGnuConfigScriptsPhase
  9957 Updating Autotools / GNU config script to a newer upstream version: ./build/autoconf/config.sub
  9958 Updating Autotools / GNU config script to a newer upstream version: ./js/src/ctypes/libffi/config.sub
  9959 Updating Autotools / GNU config script to a newer upstream version: ./modules/freetype2/builds/unix/config.sub
  9960 Updating Autotools / GNU config script to a newer upstream version: ./intl/icu/source/config.sub
  9961 Updating Autotools / GNU config script to a newer upstream version: ./toolkit/crashreporter/google-breakpad/autotools/config.sub
  9962 Updating Autotools / GNU config script to a newer upstream version: ./nsprpub/build/autoconf/config.sub
  9963 Updating Autotools / GNU config script to a newer upstream version: ./ipc/chromium/src/third_party/libevent/config.sub
  9964 Updating Autotools / GNU config script to a newer upstream version: ./memory/jemalloc/src/build-aux/config.sub
  9965 Updating Autotools / GNU config script to a newer upstream version: ./build/autoconf/config.guess
  9966 Updating Autotools / GNU config script to a newer upstream version: ./js/src/ctypes/libffi/config.guess
  9967 Updating Autotools / GNU config script to a newer upstream version: ./modules/freetype2/builds/unix/config.guess
  9968 Updating Autotools / GNU config script to a newer upstream version: ./intl/icu/source/config.guess
  9969 Updating Autotools / GNU config script to a newer upstream version: ./toolkit/crashreporter/google-breakpad/autotools/config.guess
  9970 Updating Autotools / GNU config script to a newer upstream version: ./nsprpub/build/autoconf/config.guess
  9971 Updating Autotools / GNU config script to a newer upstream version: ./ipc/chromium/src/third_party/libevent/config.guess
  9972 Updating Autotools / GNU config script to a newer upstream version: ./memory/jemalloc/src/build-aux/config.guess
  9973 configuring
  9974 fixing libtool script ./ctypes/libffi/ltmain.sh
  9975 configure flags: --prefix=/nix/store/y3aqbadvpm9k9ifbqx5nls85p18vnlsa-spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf --with-system-nspr --with-system-zlib --with-system-icu --with-intl-api --enable-readline --enable-shared-js -\
       -build=x86_64-unknown-linux-gnu --host=armv7l-unknown-linux-gnueabihf --includedir=/nix/store/7dwdqfjvi7dc49gbmggxqzgh2s5d7v3y-spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf-dev/include
  9976 Creating Python environment
  9977 New python executable in /build/firefox-52.9.0esr/_virtualenv/bin/python2.7
  9978 Also creating executable in /build/firefox-52.9.0esr/_virtualenv/bin/python
  9979 Installing setuptools, pip, wheel...done.
  9980 running build_ext
  9981 copying build/lib.linux-x86_64-2.7/psutil/_psutil_linux.so -> psutil
  9982 copying build/lib.linux-x86_64-2.7/psutil/_psutil_posix.so -> psutil
  9983 
  9984 Reexecuting in the virtualenv
  9985 checking for a shell... /nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash
  9986 checking for host system type... armv7l-unknown-linux-gnueabihf
  9987 checking for target system type... armv7l-unknown-linux-gnueabihf
  9988 checking for the Android toolchain directory... not found
  9989 Traceback (most recent call last):
  9990   File "./../../configure.py", line 107, in <module>
  9991     sys.exit(main(sys.argv))
  9992   File "./../../configure.py", line 26, in main
  9993     sandbox.run(os.path.join(os.path.dirname(__file__), 'moz.configure'))
  9994   File "/build/firefox-52.9.0esr/python/mozbuild/mozbuild/configure/__init__.py", line 359, in run
  9995     raise InvalidOptionError('Unknown option: %s' % without_value)
  9996 mozbuild.configure.options.InvalidOptionError: Unknown option: --build
  9997 builder for '/nix/store/ji3izg5dpr3b2dzv8033crfjzb53nlhg-spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1
  9998 error: build of '/nix/store/ji3izg5dpr3b2dzv8033crfjzb53nlhg-spidermonkey-52.9.0-armv7l-unknown-linux-gnueabihf.drv' failed
```
