From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mysql-workbench:_8.0.15_=E2=86=92_8.0.19?=
Date: Thu, 12 Mar 2020 00:37:18 +0000
Message-ID: <82362.c597948461@nixpkgs.nixlore.dev>
In-Reply-To: <82362@nixpkgs.nixlore.dev>
References: <82362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82362#issuecomment-597948461
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to fail to build at the moment:

```
FAILED: library/forms/swig/CMakeFiles/_cairo.dir/cairoPYTHON_wrap.cxx library/forms/swig/cairo.py
cd /build/mysql-workbench-community-8.0.19-src/build/library/forms/swig && /nix/store/axr6w82a3l3rvn415jvaly4h1n01d0m6-cmake-3.16.4/bin/cmake -E make_directory /build/mysql-workbench-community-8.0.19-src/build/library/forms/swig /build/mysql-workbench-community-8.0.19-src/build/library/forms/swig/CMakeFiles/_cairo.dir && /nix/store/axr6w82a3l3rvn415jvaly4h1n01d0m6-cmake-3.16.4/bin/cmake -E env SWIG_LIB=/nix/store/p0qmm7rsajp7yasxlvkql9qdg2crk4f5-swig-3.0.12/share/swig/3.0.12 /nix/store/p0qmm7rsajp7yasxlvkql9qdg2crk4f5-swig-3.0.12/bin/swig -python -w312 -DCAIRO_HAS_PNG_FUNCTIONS=1 -fcompact -DSWIG_PYTHON_LEGACY_BOOL -I/var/empty/include -outdir /build/mysql-workbench-community-8.0.19-src/build/library/forms/swig -c++ -interface _cairo -o /build/mysql-workbench-community-8.0.19-src/build/library/forms/swig/CMakeFiles/_cairo.dir/cairoPYTHON_wrap.cxx /build/mysql-workbench-community-8.0.19-src/library/forms/swig/cairo.i
/build/mysql-workbench-community-8.0.19-src/library/forms/swig/cairo.i:180: Error: Unable to find 'cairo/cairo.h'
[558/788] Building CXX object library/forms/CMakeFiles/mforms.dir/home_screen_connections.cpp.o

```
