From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wafHook: allow overriding phases and disabling of cross flags
Date: Fri, 05 Nov 2021 23:23:23 +0000
Message-ID: <79593.c962275855@nixpkgs.nixlore.dev>
In-Reply-To: <79593@nixpkgs.nixlore.dev>
References: <79593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79593#issuecomment-962275855
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says this change broke `clasp-common-lisp` (not built by hydra due to size):

```
$ nix build -f. clasp-common-lisp
...
       > fixing cmake files...
       > cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/6m6vjmfmh9zvzxgyd6207d2jbn19vpcl-clasp-0.8.99.20181128/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/6m6vjmfmh9zvzxgyd6207d2jbn19vpcl-clasp-0.8.99.20181128/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/6m6vjmfmh9zvzxgyd6207d2jbn19vpcl-clasp-0.8.99.20181128/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/6m6vjmfmh9zvzxgyd6207d2jbn19vpcl-clasp-0.8.99.20181128/share/doc/clasp -DCMAKE_INSTALL_INFODIR=/nix/store/6m6vjmfmh9zvzxgyd6207d2jbn19vpcl-clasp-0.8.99.20181128/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/6m6vjmfmh9zvzxgyd6207d2jbn19vpcl-clasp-0.8.99.20181128/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/6m6vjmfmh9zvzxgyd6207d2jbn19vpcl-clasp-0.8.99.20181128/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/6m6vjmfmh9zvzxgyd6207d2jbn19vpcl-clasp-0.8.99.20181128/include -DCMAKE_INSTALL_SBINDIR=/nix/store/6m6vjmfmh9zvzxgyd6207d2jbn19vpcl-clasp-0.8.99.20181128/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/6m6vjmfmh9zvzxgyd6207d2jbn19vpcl-clasp-0.8.99.20181128/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/6m6vjmfmh9zvzxgyd6207d2jbn19vpcl-clasp-0.8.99.20181128/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/i4vkm15x5aw5q11xfl37m1ymcmlmyy6a-clang-wrapper-6.0.1/bin/strip -DCMAKE_RANLIB=/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/ffcrrgb6k5h7crr93dj90bi9fy1jvj16-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/6m6vjmfmh9zvzxgyd6207d2jbn19vpcl-clasp-0.8.99.20181128
       > CMake Error: The source directory "/build/source" does not appear to contain CMakeLists.txt.
       > Specify --help for usage, or press the help button on the CMake GUI.
```
