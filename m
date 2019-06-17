From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Updated proj to 6.1.0
Date: Mon, 17 Jun 2019 05:59:25 +0000
Message-ID: <63134.c502545232@nixpkgs.nixlore.dev>
In-Reply-To: <63134@nixpkgs.nixlore.dev>
References: <63134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63134#issuecomment-502545232
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `python3Packages.cartopy`. Here is the build error:

~~~
In file included from lib/cartopy/_trace.h:27:0,
                 from lib/cartopy/trace.cpp:608:
/nix/store/vwkxzx4iwwjk10rmq7i2c7phr9mq8svj-proj-6.1.0/include/proj_api.h:37:2: error: #error 'To use the proj_api.h you must define the macro ACCEPT_USE_OF_DEPRECATED_PROJ_API_H'
 #error 'To use the proj_api.h you must define the macro ACCEPT_USE_OF_DEPRECATED_PROJ_API_H'
  ^~~~~
/nix/store/8l17hs2nyc79432hw3caw2vzx5z00d78-python3.7-Cython-0.29.7/lib/python3.7/site-packages/Cython/Compiler/Main.py:367: FutureWarning: Cython directive 'language_level' not set, using 2 for now (Py2). This will change in a later release! File: /build/Cartopy-0.17.0/lib/cartopy/trace.pyx
  tree = Parsing.p_module(s, pxd, full_module_name)
error: command 'gcc' failed with exit status 1
~~~

This breaks `saga_2_3_2`:

~~~
libtool: compile:  g++ -DHAVE_CONFIG_H -I. -I../../../.. -fPIC -I../../../../src/saga_core -D_SAGA_LINUX -D_TYPEDEF_BYTE -D_TYPEDEF_WORD -D_SAGA_UNICODE -fopenmp -lgomp -c crs_assign.cpp  -fPIC -DPIC -o .libs/crs_assign.o
In file included from PROJ4_Shapes.h:68:0,
                 from MLB_Interface.cpp:104:
PROJ4_Base.h:71:10: fatal error: projects.h: No such file or directory
 #include <projects.h>
          ^~~~~~~~~~~~
compilation terminated.
make[5]: *** [Makefile:562: MLB_Interface.lo] Error 1
~~~
