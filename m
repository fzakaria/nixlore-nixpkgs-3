From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysql-workbench fails to build due to warnings
Date: Wed, 29 Jan 2020 11:51:10 +0000
Message-ID: <78770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78770
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On `master`, `mysql-workbench` fails to build because there are lots of compiler warnings and those are treated as errors.

**To Reproduce**
Steps to reproduce the behavior:
1. check out the `master` branch of https://github.com/NixOS/nixpkgs
2. in the repo's root directory, run
   ```bash
   nix-build -A mysql-workbench
   ```
**Expected behavior**
Build succeeds and a `result` symlink is created pointing to the build result.

**Observed behavior**
Build fails with the following output (click to expand)
```
these derivations will be built:
  /nix/store/xijdl1dh44jrlyc412yh23dfzg3jba0r-mysql-workbench-8.0.15.drv
building '/nix/store/xijdl1dh44jrlyc412yh23dfzg3jba0r-mysql-workbench-8.0.15.drv'...
unpacking sources
unpacking source archive /nix/store/c61xld8mimd9mb5kjnndh8wz8h9phys4-mysql-workbench-community-8.0.15-src.tar.gz
source root is mysql-workbench-community-8.0.15-src
setting SOURCE_DATE_EPOCH to timestamp 1548858032 of file mysql-workbench-community-8.0.15-src/frontend/windows/sqlide/sqlide.fe.csproj
patching sources
applying patch /nix/store/bcy3z3cpb2rr579sdyhn09k9211xq02f-fix-gdal-includes.patch
patching file backend/wbpublic/grt/spatial_handler.h
patching file backend/wbpublic/grtui/geom_draw_box.h
patching file backend/wbpublic/objimpl/db.query/db_query_Resultset.cpp
applying patch /nix/store/n29sr7aiv01nnw3j3i7wz2092saqsv7r-hardcode-paths.patch
patching file frontend/linux/workbench/mysql-workbench.in
patching file plugins/migration/frontend/migration_bulk_copy_data.py
patching file plugins/wb.admin/backend/wb_server_control.py
patching file plugins/wb.admin/backend/wb_server_management.py
patching script interpreter paths in tools/get_wb_version.sh
tools/get_wb_version.sh: interpreter directive changed from "/bin/bash" to "/nix/store/715fljdrspphbdk255r729zxp4w7lcgk-bash-4.4-p23/bin/bash"
configuring
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/b899pxh3qllz130h9drdfvvbnld1y38p-mysql-workbench-8.0.15/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/b899pxh3qllz130h9drdfvvbnld1y38p-mysql-workbench-8.0.15/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/b899pxh3qllz130h9drdfvvbnld1y38p-mysql-workbench-8.0.15/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/b899pxh3qllz130h9drdfvvbnld1y38p-mysql-workbench-8.0.15/share/doc/ -DCMAKE_INSTALL_INFODIR=/nix/store/b899pxh3qllz130h9drdfvvbnld1y38p-mysql-workbench-8.0.15/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/b899pxh3qllz130h9drdfvvbnld1y38p-mysql-workbench-8.0.15/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/b899pxh3qllz130h9drdfvvbnld1y38p-mysql-workbench-8.0.15/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/b899pxh3qllz130h9drdfvvbnld1y38p-mysql-workbench-8.0.15/include -DCMAKE_INSTALL_SBINDIR=/nix/store/b899pxh3qllz130h9drdfvvbnld1y38p-mysql-workbench-8.0.15/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/b899pxh3qllz130h9drdfvvbnld1y38p-mysql-workbench-8.0.15/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/b899pxh3qllz130h9drdfvvbnld1y38p-mysql-workbench-8.0.15/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_DEPLOYMENT_TARGET= -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=last -DCMAKE_STRIP=/nix/store/7bhi29ainf5rjrk7k7wyhndyskzyhsxh-binutils-2.31.1/bin/strip -DCMAKE_RANLIB=/nix/store/7bhi29ainf5rjrk7k7wyhndyskzyhsxh-binutils-2.31.1/bin/ranlib -DCMAKE_AR=/nix/store/7bhi29ainf5rjrk7k7wyhndyskzyhsxh-binutils-2.31.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/b899pxh3qllz130h9drdfvvbnld1y38p-mysql-workbench-8.0.15 -DMySQL_CONFIG_PATH=/nix/store/92yf0q6sd157q3gwwnq7c72bi5iygz1d-mysql-5.7.27/bin/mysql_config -DIODBC_CONFIG_PATH=/nix/store/4jhg5crznm6qdzqj0sway2qnd2mhq2p0-libiodbc-3.52.12/bin/iodbc-config -DWITH_ANTLR_JAR=/nix/store/vlcnkr1k6n0qj5vphzgpcn9zsrwyxnid-antlr-4.7.2/share/java/antlr-4.7.2-complete.jar
-- The C compiler identification is GNU 9.2.0
-- The CXX compiler identification is GNU 9.2.0
-- Check for working C compiler: /nix/store/w24ln4ja8i3xxfy63g9hqsnyfq4kq9mj-gcc-wrapper-9.2.0/bin/gcc
-- Check for working C compiler: /nix/store/w24ln4ja8i3xxfy63g9hqsnyfq4kq9mj-gcc-wrapper-9.2.0/bin/gcc -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working CXX compiler: /nix/store/w24ln4ja8i3xxfy63g9hqsnyfq4kq9mj-gcc-wrapper-9.2.0/bin/g++
-- Check for working CXX compiler: /nix/store/w24ln4ja8i3xxfy63g9hqsnyfq4kq9mj-gcc-wrapper-9.2.0/bin/g++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PkgConfig: /nix/store/zr0ick1qd775xmqp64c7cac8vsdff5sf-pkg-config-0.29.2/bin/pkg-config (found version "0.29.2")
-- Found X11: /nix/store/3l27k560k2n3f2cjw6m7l3b3lxb0r645-xorgproto-2019.1/include
-- Looking for XOpenDisplay in /nix/store/g4s05ypfyqnfk95hbx69v32d9vw9xvy3-libX11-1.6.8/lib/libX11.so;/nix/store/28yh74fl216ay10mb20k2j1bs5ymwmlw-libXext-1.3.4/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/g4s05ypfyqnfk95hbx69v32d9vw9xvy3-libX11-1.6.8/lib/libX11.so;/nix/store/28yh74fl216ay10mb20k2j1bs5ymwmlw-libXext-1.3.4/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Looking for IceConnectionNumber in ICE
-- Looking for IceConnectionNumber in ICE - found
-- ANTLR jar: /nix/store/vlcnkr1k6n0qj5vphzgpcn9zsrwyxnid-antlr-4.7.2/share/java/antlr-4.7.2-complete.jar
-- Checking for module 'gtk+-3.0'
--   Found gtk+-3.0, version 3.24.13
Package libselinux was not found in the pkg-config search path.
Perhaps you should add the directory containing `libselinux.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libselinux', required by 'gio-2.0', not found
Package libselinux was not found in the pkg-config search path.
Perhaps you should add the directory containing `libselinux.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libselinux', required by 'gio-2.0', not found
Package libselinux was not found in the pkg-config search path.
Perhaps you should add the directory containing `libselinux.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libselinux', required by 'gio-2.0', not found
Package libselinux was not found in the pkg-config search path.
Perhaps you should add the directory containing `libselinux.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libselinux', required by 'gio-2.0', not found
-- Checking for module 'gtkmm-3.0'
--   Found gtkmm-3.0, version 3.24.2
Package libselinux was not found in the pkg-config search path.
Perhaps you should add the directory containing `libselinux.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libselinux', required by 'gio-2.0', not found
Package libselinux was not found in the pkg-config search path.
Perhaps you should add the directory containing `libselinux.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libselinux', required by 'gio-2.0', not found
Package libselinux was not found in the pkg-config search path.
Perhaps you should add the directory containing `libselinux.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libselinux', required by 'gio-2.0', not found
Package libselinux was not found in the pkg-config search path.
Perhaps you should add the directory containing `libselinux.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libselinux', required by 'gio-2.0', not found
-- Checking for module 'gthread-2.0'
--   Found gthread-2.0, version 2.62.4
-- Checking for module 'gmodule-2.0'
--   Found gmodule-2.0, version 2.62.4
-- Checking for module 'glib-2.0>=2.30'
--   Found glib-2.0, version 2.62.4
-- Looking for pthread.h
-- Looking for pthread.h - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Failed
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE
-- Found SWIG: /nix/store/fwbvylbama10an1cvym34hnva8x6hpv0-swig-3.0.12/bin/swig (found version "3.0.12")
-- Found ANTLR4: /nix/store/jkbxjf73sfwcnxr4ss86f3cxklwa12p1-antlr-runtime-cpp-4.7.2/lib/libantlr4-runtime.so
ANTLR4 INCLUDE DIR: /nix/store/1sqxmhzq7il552q1cqnf2dzdsw4l7ppz-antlr-runtime-cpp-4.7.2-dev/include/antlr4-runtime
ANTLR4 LIB DIR: -L/nix/store/jkbxjf73sfwcnxr4ss86f3cxklwa12p1-antlr-runtime-cpp-4.7.2/lib -lantlr4-runtime
-- Found PythonLibs: /nix/store/43a2f56rpbz19xq6b7jvlkqb0a7rphf9-python-2.7.17/lib/libpython2.7.so (found suitable version "2.7.17", minimum required is "2.6")
-- Found MySQL: /nix/store/92yf0q6sd157q3gwwnq7c72bi5iygz1d-mysql-5.7.27/include/mysql (found suitable version "5.7.27", minimum required is "5.6.0")
MySQL_INCLUDE_DIRS: /nix/store/92yf0q6sd157q3gwwnq7c72bi5iygz1d-mysql-5.7.27/include/mysql
MySQL_LIBRARIES: -L/nix/store/92yf0q6sd157q3gwwnq7c72bi5iygz1d-mysql-5.7.27/lib -lmysqlclient -lpthread -lz -lm -lrt -latomic -lssl -lcrypto -ldl
-- Found LibXml2: /nix/store/qmlb4is72a65wrbkaz8zdn14k90hy84v-libxml2-2.9.10/lib/libxml2.so (found version "2.9.10")
CMake Warning (dev) at /nix/store/5jiiyj432imn01aj22dfkq227xsfdj61-cmake-3.16.2/share/cmake-3.16/Modules/FindOpenGL.cmake:275 (message):
  Policy CMP0072 is not set: FindOpenGL prefers GLVND by default when
  available.  Run "cmake --help-policy CMP0072" for policy details.  Use the
  cmake_policy command to set the policy and suppress this warning.

  FindOpenGL found both a legacy GL library:

    OPENGL_gl_LIBRARY: /nix/store/fmayrmiz66mpvh2cqzvvwg748zgfr8md-libGL-1.2.0/lib/libGL.so

  and GLVND libraries for OpenGL and GLX:

    OPENGL_opengl_LIBRARY: /nix/store/fmayrmiz66mpvh2cqzvvwg748zgfr8md-libGL-1.2.0/lib/libOpenGL.so
    OPENGL_glx_LIBRARY: /nix/store/fmayrmiz66mpvh2cqzvvwg748zgfr8md-libGL-1.2.0/lib/libGLX.so

  OpenGL_GL_PREFERENCE has not been set to "GLVND" or "LEGACY", so for
  compatibility with CMake 3.10 and below the legacy GL library will be used.
Call Stack (most recent call first):
  CMakeLists.txt:114 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found OpenGL: /nix/store/fmayrmiz66mpvh2cqzvvwg748zgfr8md-libGL-1.2.0/lib/libOpenGL.so
-- Found MySQLCppConn: /nix/store/9al8yy483dflk45jkj82vznnn3bfqz6p-libmysqlconnectorcpp-1.1.9/lib/libmysqlcppconn.so (found suitable version "1.1.9", minimum required is "1.1.8")
-- Found VSQLITE: /nix/store/y827dsd3l6m37bbm4arwjv4h2m2hn68s-vsqlite-0.3.13/lib/libvsqlitepp.so
VSQLITE INCLUDE DIR: /nix/store/y827dsd3l6m37bbm4arwjv4h2m2hn68s-vsqlite-0.3.13/include
VSQLITE LIB DIR: -L/nix/store/y827dsd3l6m37bbm4arwjv4h2m2hn68s-vsqlite-0.3.13/lib -lvsqlitepp
-- Found GDAL: /nix/store/0pilmfn2lm167mpx19rh7yp0rh9icr44-gdal-3.0.1/lib/libgdal.so (found version "3.0.1")
-- Found Boost: /nix/store/id2p5ggrqqip7q89dm2bdpwmdcxvhm2c-boost-1.69.0-dev/include (found version "1.69.0")
-- Found LibSSH: /nix/store/mfsh079lc6vg7s5hxpzc4zfnvz5lfq1p-libssh-0.8.7/lib/libssh.so (found suitable version "0.8.7", minimum required is "0.8.5")
-- Found OpenSSL: /nix/store/hkqjmkfiiwpifazc9fh7lk67r81b6hxi-openssl-1.1.1d/lib/libcrypto.so (found version "1.1.1d")
-- Found IODBC: /nix/store/4jhg5crznm6qdzqj0sway2qnd2mhq2p0-libiodbc-3.52.12/bin/iodbc-config
Found iodbc, using it as ODBC library.
-- Checking for modules 'libpcre;libpcrecpp'
--   Found libpcre, version 8.43
--   Found libpcrecpp, version 8.43
-- Checking for module 'cairo>=1.5.12'
--   Found cairo, version 1.16.0
-- Checking for module 'uuid'
--   Found uuid, version 2.33.2
-- Checking for module 'libzip'
--   Found libzip, version 1.5.2
-- Checking for module 'libsecret-1'
--   Found libsecret-1, version 0.20.0
Package libselinux was not found in the pkg-config search path.
Perhaps you should add the directory containing `libselinux.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libselinux', required by 'gio-2.0', not found
Package libselinux was not found in the pkg-config search path.
Perhaps you should add the directory containing `libselinux.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libselinux', required by 'gio-2.0', not found
Package libselinux was not found in the pkg-config search path.
Perhaps you should add the directory containing `libselinux.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libselinux', required by 'gio-2.0', not found
Package libselinux was not found in the pkg-config search path.
Perhaps you should add the directory containing `libselinux.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libselinux', required by 'gio-2.0', not found
-- Looking for include file sys/prctl.h
-- Looking for include file sys/prctl.h - found
-- Looking for strtol
-- Looking for strtol - found
-- Looking for strtoll
-- Looking for strtoll - found
-- Looking for strtold
-- Looking for strtold - found
-- Looking for strtoull
-- Looking for strtoull - found
-- Looking for strtoimax
-- Looking for strtoimax - found
-- Looking for strtoumax
-- Looking for strtoumax - found
Using C++14 standard
Found Scintilla Version: 3.7.3
CMake Warning (dev) at /nix/store/5jiiyj432imn01aj22dfkq227xsfdj61-cmake-3.16.2/share/cmake-3.16/Modules/UseSWIG.cmake:607 (message):
  Policy CMP0078 is not set: UseSWIG generates standard target names.  Run
  "cmake --help-policy CMP0078" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.

Call Stack (most recent call first):
  library/forms/swig/CMakeLists.txt:88 (swig_add_library)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at /nix/store/5jiiyj432imn01aj22dfkq227xsfdj61-cmake-3.16.2/share/cmake-3.16/Modules/UseSWIG.cmake:460 (message):
  Policy CMP0086 is not set: UseSWIG honors SWIG_MODULE_NAME via -module
  flag.  Run "cmake --help-policy CMP0086" for policy details.  Use the
  cmake_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  /nix/store/5jiiyj432imn01aj22dfkq227xsfdj61-cmake-3.16.2/share/cmake-3.16/Modules/UseSWIG.cmake:702 (SWIG_ADD_SOURCE_TO_MODULE)
  library/forms/swig/CMakeLists.txt:88 (swig_add_library)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at /nix/store/5jiiyj432imn01aj22dfkq227xsfdj61-cmake-3.16.2/share/cmake-3.16/Modules/UseSWIG.cmake:607 (message):
  Policy CMP0078 is not set: UseSWIG generates standard target names.  Run
  "cmake --help-policy CMP0078" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.

Call Stack (most recent call first):
  library/forms/swig/CMakeLists.txt:105 (swig_add_library)
This warning is for project developers.  Use -Wno-dev to suppress it.

CMake Warning (dev) at /nix/store/5jiiyj432imn01aj22dfkq227xsfdj61-cmake-3.16.2/share/cmake-3.16/Modules/UseSWIG.cmake:460 (message):
  Policy CMP0086 is not set: UseSWIG honors SWIG_MODULE_NAME via -module
  flag.  Run "cmake --help-policy CMP0086" for policy details.  Use the
  cmake_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  /nix/store/5jiiyj432imn01aj22dfkq227xsfdj61-cmake-3.16.2/share/cmake-3.16/Modules/UseSWIG.cmake:702 (SWIG_ADD_SOURCE_TO_MODULE)
  library/forms/swig/CMakeLists.txt:105 (swig_add_library)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR


-- Build files have been written to: /build/mysql-workbench-community-8.0.15-src/build
cmake: enabled parallel building
building
build flags: -j8 -l8
[4/781] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/ScintillaGTKAccessible.cxx.opp.ocpp.o
../ext/scintilla/gtk/ScintillaGTKAccessible.cxx:153:13: warning: G_ADD_PRIVATE
  153 |  return SCINTILLA_OBJECT_ACCESSIBLE_GET_PRIVATE(accessible)->pscin;
      |             ^~~~~~~~~~~~~~~
../ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1148:13: warning: G_ADD_PRIVATE
 1148 |  ScintillaObjectAccessiblePrivate *priv = SCINTILLA_OBJECT_ACCESSIBLE_GET_PRIVATE(accessible);
      |             ^~~~~~~~~~~~~~~
../ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1160:13: warning: G_ADD_PRIVATE
 1160 |  ScintillaObjectAccessiblePrivate *priv = SCINTILLA_OBJECT_ACCESSIBLE_GET_PRIVATE(accessible);
      |             ^~~~~~~~~~~~~~~
../ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1177:13: warning: G_ADD_PRIVATE
 1177 |  ScintillaObjectAccessiblePrivate *priv = SCINTILLA_OBJECT_ACCESSIBLE_GET_PRIVATE(object);
      |             ^~~~~~~~~~~~~~~
../ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1208:13: warning: G_ADD_PRIVATE
 1208 |  ScintillaObjectAccessiblePrivate *priv = SCINTILLA_OBJECT_ACCESSIBLE_GET_PRIVATE(accessible);
      |             ^~~~~~~~~~~~~~~
In file included from ../ext/scintilla/gtk/ScintillaGTKAccessible.cxx:124:
../ext/scintilla/gtk/ScintillaGTK.h:57:11: warning: 'GTimeVal' is deprecated: Use 'GDateTime' instead [-Wdeprecated-declarations]
   57 |  GTimeVal lastWheelMouseTime;
      |           ^~~~~~~~~~~~~~~~~~
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/galloca.h:32,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib.h:30,
                 from ../ext/scintilla/gtk/ScintillaGTKAccessible.cxx:64:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/gtypes.h:549:26: note: declared here
  549 | typedef struct _GTimeVal GTimeVal GLIB_DEPRECATED_TYPE_IN_2_62_FOR(GDateTime);
      |                          ^~~~~~~~
../ext/scintilla/gtk/ScintillaGTKAccessible.cxx: In function 'GType scintilla_object_accessible_get_type(GType)':
../ext/scintilla/gtk/ScintillaGTKAccessible.cxx:998:21: warning: cast between incompatible function types from 'void (*)(ScintillaObjectAccessibleClass*)' {aka 'void (*)(_GtkAccessibleClass*)'} to 'GClassInitFunc' {aka 'void (*)(void*, void*)'} [-Wcast-function-type]
  998 |    (GClassInitFunc) scintilla_object_accessible_class_init, /* class init */
      |                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1003:24: warning: cast between incompatible function types from 'void (*)(ScintillaObjectAccessible*)' {aka 'void (*)(_GtkAccessible*)'} to 'GInstanceInitFunc' {aka 'void (*)(_GTypeInstance*, void*)'} [-Wcast-function-type]
 1003 |    (GInstanceInitFunc) scintilla_object_accessible_init,  /* instance init */
      |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1008:63: warning: cast between incompatible function types from 'void (*)(AtkTextIface*)' {aka 'void (*)(_AtkTextIface*)'} to 'GInterfaceInitFunc' {aka 'void (*)(void*, void*)'} [-Wcast-function-type]
 1008 |    (GInterfaceInitFunc) ScintillaGTKAccessible::AtkTextIface::init,
      |                                                               ^~~~
../ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1014:71: warning: cast between incompatible function types from 'void (*)(AtkEditableTextIface*)' {aka 'void (*)(_AtkEditableTextIface*)'} to 'GInterfaceInitFunc' {aka 'void (*)(void*, void*)'} [-Wcast-function-type]
 1014 |    (GInterfaceInitFunc) ScintillaGTKAccessible::AtkEditableTextIface::init,
      |                                                                       ^~~~
../ext/scintilla/gtk/ScintillaGTKAccessible.cxx: In function 'void scintilla_object_accessible_class_init(ScintillaObjectAccessibleClass*)':
../ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1204:75: warning: 'void g_type_class_add_private(gpointer, gsize)' is deprecated [-Wdeprecated-declarations]
 1204 |  g_type_class_add_private(klass, sizeof (ScintillaObjectAccessiblePrivate));
      |                                                                           ^
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/gobject/gobject.h:24,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/gobject/gbinding.h:29,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib-object.h:23,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/gio/gioenums.h:28,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/gio/giotypes.h:28,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/gio/gio.h:26,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:28,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdk.h:32,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gtk/gtk.h:30,
                 from ../ext/scintilla/gtk/ScintillaGTKAccessible.cxx:65:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/gobject/gtype.h:1308:10: note: declared here
 1308 | void     g_type_class_add_private       (gpointer                    g_class,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~
../ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1204:75: warning: 'void g_type_class_add_private(gpointer, gsize)' is deprecated [-Wdeprecated-declarations]
 1204 |  g_type_class_add_private(klass, sizeof (ScintillaObjectAccessiblePrivate));
      |                                                                           ^
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/gobject/gobject.h:24,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/gobject/gbinding.h:29,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib-object.h:23,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/gio/gioenums.h:28,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/gio/giotypes.h:28,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/gio/gio.h:26,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:28,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdk.h:32,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gtk/gtk.h:30,
                 from ../ext/scintilla/gtk/ScintillaGTKAccessible.cxx:65:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/gobject/gtype.h:1308:10: note: declared here
 1308 | void     g_type_class_add_private       (gpointer                    g_class,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~
At global scope:
cc1plus: warning: unrecognized command line option '-Wno-deprecated-register'
[6/781] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/CaseConvert.cxx.oK
In file included from ../ext/scintilla/src/CaseConvert.cxx:18:
../ext/scintilla/gtk/../lexlib/StringCopy.h: In function 'void {anonymous}::SetupConversions(Scintilla::CaseConversion)':
../ext/scintilla/gtk/../lexlib/StringCopy.h:23:19: warning: array subscript 5 is outside array bounds of 'char [5]' [-Warray-bounds]
   23 |   dest[i] = source[i];
      |             ~~~~~~^
../ext/scintilla/src/CaseConvert.cxx:494:7: note: while referencing 'lowerUTF8'
  494 |  char lowerUTF8[UTF8MaxBytes+1];
      |       ^~~~~~~~~
In file included from ../ext/scintilla/src/CaseConvert.cxx:18:
../ext/scintilla/gtk/../lexlib/StringCopy.h:23:19: warning: array subscript 6 is outside array bounds of 'char [5]' [-Warray-bounds]
   23 |   dest[i] = source[i];
      |             ~~~~~~^
../ext/scintilla/src/CaseConvert.cxx:494:7: note: while referencing 'lowerUTF8'
  494 |  char lowerUTF8[UTF8MaxBytes+1];
      |       ^~~~~~~~~
In file included from ../ext/scintilla/src/CaseConvert.cxx:18:
../ext/scintilla/gtk/../lexlib/StringCopy.h:23:19: warning: array subscript 5 is outside array bounds of 'char [5]' [-Warray-bounds]
   23 |   dest[i] = source[i];
      |             ~~~~~~^
../ext/scintilla/src/CaseConvert.cxx:496:7: note: while referencing 'upperUTF8'
  496 |  char upperUTF8[UTF8MaxBytes+1];
      |       ^~~~~~~~~
In file included from ../ext/scintilla/src/CaseConvert.cxx:18:
../ext/scintilla/gtk/../lexlib/StringCopy.h:23:19: warning: array subscript 6 is outside array bounds of 'char [5]' [-Warray-bounds]
   23 |   dest[i] = source[i];
      |             ~~~~~~^
../ext/scintilla/src/CaseConvert.cxx:496:7: note: while referencing 'upperUTF8'
  496 |  char upperUTF8[UTF8MaxBytes+1];
      |       ^~~~~~~~~
In file included from ../ext/scintilla/src/CaseConvert.cxx:18:
../ext/scintilla/gtk/../lexlib/StringCopy.h:23:19: warning: array subscript 5 is outside array bounds of 'char [5]' [-Warray-bounds]
   23 |   dest[i] = source[i];
      |             ~~~~~~^
../ext/scintilla/src/CaseConvert.cxx:494:7: note: while referencing 'lowerUTF8'
  494 |  char lowerUTF8[UTF8MaxBytes+1];
      |       ^~~~~~~~~
In file included from ../ext/scintilla/src/CaseConvert.cxx:18:
../ext/scintilla/gtk/../lexlib/StringCopy.h:23:19: warning: array subscript 6 is outside array bounds of 'char [5]' [-Warray-bounds]
   23 |   dest[i] = source[i];
      |             ~~~~~~^
../ext/scintilla/src/CaseConvert.cxx:494:7: note: while referencing 'lowerUTF8'
  494 |  char lowerUTF8[UTF8MaxBytes+1];
      |       ^~~~~~~~~
In file included from ../ext/scintilla/src/CaseConvert.cxx:18:
../ext/scintilla/gtk/../lexlib/StringCopy.h:23:19: warning: array subscript 5 is outside array bounds of 'char [5]' [-Warray-bounds]
   23 |   dest[i] = source[i];
      |             ~~~~~~^
../ext/scintilla/src/CaseConvert.cxx:494:7: note: while referencing 'lowerUTF8'
  494 |  char lowerUTF8[UTF8MaxBytes+1];
      |       ^~~~~~~~~
In file included from ../ext/scintilla/src/CaseConvert.cxx:18:
../ext/scintilla/gtk/../lexlib/StringCopy.h:23:19: warning: array subscript 6 is outside array bounds of 'char [5]' [-Warray-bounds]
   23 |   dest[i] = source[i];
      |             ~~~~~~^
../ext/scintilla/src/CaseConvert.cxx:494:7: note: while referencing 'lowerUTF8'
  494 |  char lowerUTF8[UTF8MaxBytes+1];
      |       ^~~~~~~~~
In file included from ../ext/scintilla/src/CaseConvert.cxx:18:
../ext/scintilla/gtk/../lexlib/StringCopy.h:23:19: warning: array subscript 5 is outside array bounds of 'char [5]' [-Warray-bounds]
   23 |   dest[i] = source[i];
      |             ~~~~~~^
../ext/scintilla/src/CaseConvert.cxx:496:7: note: while referencing 'upperUTF8'
  496 |  char upperUTF8[UTF8MaxBytes+1];
      |       ^~~~~~~~~
In file included from ../ext/scintilla/src/CaseConvert.cxx:18:
../ext/scintilla/gtk/../lexlib/StringCopy.h:23:19: warning: array subscript 6 is outside array bounds of 'char [5]' [-Warray-bounds]
   23 |   dest[i] = source[i];
      |             ~~~~~~^
../ext/scintilla/src/CaseConvert.cxx:496:7: note: while referencing 'upperUTF8'
  496 |  char upperUTF8[UTF8MaxBytes+1];
      |       ^~~~~~~~~
In file included from ../ext/scintilla/src/CaseConvert.cxx:18:
../ext/scintilla/gtk/../lexlib/StringCopy.h:23:19: warning: array subscript 5 is outside array bounds of 'char [5]' [-Warray-bounds]
   23 |   dest[i] = source[i];
      |             ~~~~~~^
../ext/scintilla/src/CaseConvert.cxx:494:7: note: while referencing 'lowerUTF8'
  494 |  char lowerUTF8[UTF8MaxBytes+1];
      |       ^~~~~~~~~
In file included from ../ext/scintilla/src/CaseConvert.cxx:18:
../ext/scintilla/gtk/../lexlib/StringCopy.h:23:19: warning: array subscript 6 is outside array bounds of 'char [5]' [-Warray-bounds]
   23 |   dest[i] = source[i];
      |             ~~~~~~^
../ext/scintilla/src/CaseConvert.cxx:494:7: note: while referencing 'lowerUTF8'
  494 |  char lowerUTF8[UTF8MaxBytes+1];
      |       ^~~~~~~~~
At global scope:
cc1plus: warning: unrecognized command line option '-Wno-deprecated-register'
[9/781] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/ScintillaGTK.cxx.o.outo_cleaner.cpp.o
In file included from ../ext/scintilla/gtk/ScintillaGTK.cxx:79:
../ext/scintilla/gtk/ScintillaGTK.h:57:11: warning: 'GTimeVal' is deprecated: Use 'GDateTime' instead [-Wdeprecated-declarations]
   57 |  GTimeVal lastWheelMouseTime;
      |           ^~~~~~~~~~~~~~~~~~
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/galloca.h:32,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib.h:30,
                 from ../ext/scintilla/gtk/ScintillaGTK.cxx:21:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/gtypes.h:549:26: note: declared here
  549 | typedef struct _GTimeVal GTimeVal GLIB_DEPRECATED_TYPE_IN_2_62_FOR(GDateTime);
      |                          ^~~~~~~~
../ext/scintilla/gtk/ScintillaGTK.cxx: In constructor '{anonymous}::PreEditString::PreEditString(GtkIMContext*)':
../ext/scintilla/gtk/ScintillaGTK.cxx:444:47: warning: 'PangoScript pango_script_for_unichar(gunichar)' is deprecated: Use 'g_unichar_get_script' instead [-Wdeprecated-declarations]
  444 |   pscript = pango_script_for_unichar(uniStr[0]);
      |                                               ^
In file included from /nix/store/i12x6b8qdrwrhxvw1a28im6lbzs52kf4-pango-1.44.7-dev/include/pango-1.0/pango/pango-gravity.h:112,
                 from /nix/store/i12x6b8qdrwrhxvw1a28im6lbzs52kf4-pango-1.44.7-dev/include/pango-1.0/pango/pango-types.h:196,
                 from /nix/store/i12x6b8qdrwrhxvw1a28im6lbzs52kf4-pango-1.44.7-dev/include/pango-1.0/pango/pango-font.h:26,
                 from /nix/store/i12x6b8qdrwrhxvw1a28im6lbzs52kf4-pango-1.44.7-dev/include/pango-1.0/pango/pango-attributes.h:25,
                 from /nix/store/i12x6b8qdrwrhxvw1a28im6lbzs52kf4-pango-1.44.7-dev/include/pango-1.0/pango/pango.h:25,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdktypes.h:35,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:30,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdk.h:32,
                 from ../ext/scintilla/gtk/ScintillaGTK.cxx:23:
/nix/store/i12x6b8qdrwrhxvw1a28im6lbzs52kf4-pango-1.44.7-dev/include/pango-1.0/pango/pango-script.h:310:13: note: declared here
  310 | PangoScript pango_script_for_unichar         (gunichar             ch) G_GNUC_CONST;
      |             ^~~~~~~~~~~~~~~~~~~~~~~~
../ext/scintilla/gtk/ScintillaGTK.cxx:444:47: warning: 'PangoScript pango_script_for_unichar(gunichar)' is deprecated: Use 'g_unichar_get_script' instead [-Wdeprecated-declarations]
  444 |   pscript = pango_script_for_unichar(uniStr[0]);
      |                                               ^
In file included from /nix/store/i12x6b8qdrwrhxvw1a28im6lbzs52kf4-pango-1.44.7-dev/include/pango-1.0/pango/pango-gravity.h:112,
                 from /nix/store/i12x6b8qdrwrhxvw1a28im6lbzs52kf4-pango-1.44.7-dev/include/pango-1.0/pango/pango-types.h:196,
                 from /nix/store/i12x6b8qdrwrhxvw1a28im6lbzs52kf4-pango-1.44.7-dev/include/pango-1.0/pango/pango-font.h:26,
                 from /nix/store/i12x6b8qdrwrhxvw1a28im6lbzs52kf4-pango-1.44.7-dev/include/pango-1.0/pango/pango-attributes.h:25,
                 from /nix/store/i12x6b8qdrwrhxvw1a28im6lbzs52kf4-pango-1.44.7-dev/include/pango-1.0/pango/pango.h:25,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdktypes.h:35,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:30,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdk.h:32,
                 from ../ext/scintilla/gtk/ScintillaGTK.cxx:23:
/nix/store/i12x6b8qdrwrhxvw1a28im6lbzs52kf4-pango-1.44.7-dev/include/pango-1.0/pango/pango-script.h:310:13: note: declared here
  310 | PangoScript pango_script_for_unichar         (gunichar             ch) G_GNUC_CONST;
      |             ^~~~~~~~~~~~~~~~~~~~~~~~
../ext/scintilla/gtk/ScintillaGTK.cxx: In member function 'virtual void Scintilla::ScintillaGTK::ScrollText(int)':
../ext/scintilla/gtk/ScintillaGTK.cxx:1026:57: warning: 'void gdk_window_process_updates(GdkWindow*, gboolean)' is deprecated [-Wdeprecated-declarations]
 1026 |   gdk_window_process_updates(WindowFromWidget(wi), FALSE);
      |                                                         ^
In file included from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdkseat.h:28,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdkdisplay.h:33,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdkscreen.h:32,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:31,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdk.h:32,
                 from ../ext/scintilla/gtk/ScintillaGTK.cxx:23:
/nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdkwindow.h:1069:12: note: declared here
 1069 | void       gdk_window_process_updates     (GdkWindow    *window,
      |            ^~~~~~~~~~~~~~~~~~~~~~~~~~
../ext/scintilla/gtk/ScintillaGTK.cxx:1026:57: warning: 'void gdk_window_process_updates(GdkWindow*, gboolean)' is deprecated [-Wdeprecated-declarations]
 1026 |   gdk_window_process_updates(WindowFromWidget(wi), FALSE);
      |                                                         ^
In file included from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdkseat.h:28,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdkdisplay.h:33,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdkscreen.h:32,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:31,
                 from /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdk.h:32,
                 from ../ext/scintilla/gtk/ScintillaGTK.cxx:23:
/nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/gdk/gdkwindow.h:1069:12: note: declared here
 1069 | void       gdk_window_process_updates     (GdkWindow    *window,
      |            ^~~~~~~~~~~~~~~~~~~~~~~~~~
../ext/scintilla/gtk/ScintillaGTK.cxx: In static member function 'static gint Scintilla::ScintillaGTK::ScrollEvent(GtkWidget*, GdkEventScroll*)':
../ext/scintilla/gtk/ScintillaGTK.cxx:1836:12: warning: 'GTimeVal' is deprecated: Use 'GDateTime' instead [-Wdeprecated-declarations]
 1836 |   GTimeVal curTime;
      |            ^~~~~~~
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/galloca.h:32,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib.h:30,
                 from ../ext/scintilla/gtk/ScintillaGTK.cxx:21:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/gtypes.h:549:26: note: declared here
  549 | typedef struct _GTimeVal GTimeVal GLIB_DEPRECATED_TYPE_IN_2_62_FOR(GDateTime);
      |                          ^~~~~~~~
../ext/scintilla/gtk/ScintillaGTK.cxx:1837:30: warning: 'void g_get_current_time(GTimeVal*)' is deprecated: Use 'g_get_real_time' instead [-Wdeprecated-declarations]
 1837 |   g_get_current_time(&curTime);
      |                              ^
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/giochannel.h:33,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib.h:54,
                 from ../ext/scintilla/gtk/ScintillaGTK.cxx:21:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/gmain.h:575:8: note: declared here
  575 | void   g_get_current_time                 (GTimeVal       *result);
      |        ^~~~~~~~~~~~~~~~~~
../ext/scintilla/gtk/ScintillaGTK.cxx:1837:30: warning: 'void g_get_current_time(GTimeVal*)' is deprecated: Use 'g_get_real_time' instead [-Wdeprecated-declarations]
 1837 |   g_get_current_time(&curTime);
      |                              ^
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/giochannel.h:33,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib.h:54,
                 from ../ext/scintilla/gtk/ScintillaGTK.cxx:21:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/gmain.h:575:8: note: declared here
  575 | void   g_get_current_time                 (GTimeVal       *result);
      |        ^~~~~~~~~~~~~~~~~~
../ext/scintilla/gtk/ScintillaGTK.cxx:1856:50: warning: 'void g_get_current_time(GTimeVal*)' is deprecated: Use 'g_get_real_time' instead [-Wdeprecated-declarations]
 1856 |   g_get_current_time(&sciThis->lastWheelMouseTime);
      |                                                  ^
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/giochannel.h:33,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib.h:54,
                 from ../ext/scintilla/gtk/ScintillaGTK.cxx:21:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/gmain.h:575:8: note: declared here
  575 | void   g_get_current_time                 (GTimeVal       *result);
      |        ^~~~~~~~~~~~~~~~~~
../ext/scintilla/gtk/ScintillaGTK.cxx:1856:50: warning: 'void g_get_current_time(GTimeVal*)' is deprecated: Use 'g_get_real_time' instead [-Wdeprecated-declarations]
 1856 |   g_get_current_time(&sciThis->lastWheelMouseTime);
      |                                                  ^
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/giochannel.h:33,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib.h:54,
                 from ../ext/scintilla/gtk/ScintillaGTK.cxx:21:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/gmain.h:575:8: note: declared here
  575 | void   g_get_current_time                 (GTimeVal       *result);
      |        ^~~~~~~~~~~~~~~~~~
../ext/scintilla/gtk/ScintillaGTK.cxx: In member function 'void Scintilla::ScintillaGTK::SetCandidateWindowPos()':
../ext/scintilla/gtk/ScintillaGTK.cxx:2276:26: warning: missing initializer for member '_cairo_rectangle_int::y' [-Wmissing-field-initializers]
 2276 |  GdkRectangle imeBox = {0}; // No need to set width
      |                          ^
../ext/scintilla/gtk/ScintillaGTK.cxx:2276:26: warning: missing initializer for member '_cairo_rectangle_int::width' [-Wmissing-field-initializers]
../ext/scintilla/gtk/ScintillaGTK.cxx:2276:26: warning: missing initializer for member '_cairo_rectangle_int::height' [-Wmissing-field-initializers]
../ext/scintilla/gtk/ScintillaGTK.cxx: In function 'GType scintilla_get_type()':
../ext/scintilla/gtk/ScintillaGTK.cxx:2991:23: warning: cast between incompatible function types from 'void (*)(ScintillaClass*)' {aka 'void (*)(_ScintillaClass*)'} to 'GClassInitFunc' {aka 'void (*)(void*, void*)'} [-Wcast-function-type]
 2991 |      (GClassInitFunc) scintilla_class_init,
      |                       ^~~~~~~~~~~~~~~~~~~~
../ext/scintilla/gtk/ScintillaGTK.cxx:2996:26: warning: cast between incompatible function types from 'void (*)(ScintillaObject*)' {aka 'void (*)(_ScintillaObject*)'} to 'GInstanceInitFunc' {aka 'void (*)(_GTypeInstance*, void*)'} [-Wcast-function-type]
 2996 |      (GInstanceInitFunc) scintilla_init,
      |                          ^~~~~~~~~~~~~~
At global scope:
cc1plus: warning: unrecognized command line option '-Wno-deprecated-register'
[11/781] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/PlatGTK.cxx.oonState.cxx.o
../ext/scintilla/gtk/PlatGTK.cxx: In constructor 'Scintilla::ElapsedTime::ElapsedTime()':
../ext/scintilla/gtk/PlatGTK.cxx:1954:11: warning: 'GTimeVal' is deprecated: Use 'GDateTime' instead [-Wdeprecated-declarations]
 1954 |  GTimeVal curTime;
      |           ^~~~~~~
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/galloca.h:32,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib.h:30,
                 from ../ext/scintilla/gtk/PlatGTK.cxx:17:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/gtypes.h:549:26: note: declared here
  549 | typedef struct _GTimeVal GTimeVal GLIB_DEPRECATED_TYPE_IN_2_62_FOR(GDateTime);
      |                          ^~~~~~~~
../ext/scintilla/gtk/PlatGTK.cxx:1955:29: warning: 'void g_get_current_time(GTimeVal*)' is deprecated: Use 'g_get_real_time' instead [-Wdeprecated-declarations]
 1955 |  g_get_current_time(&curTime);
      |                             ^
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/giochannel.h:33,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib.h:54,
                 from ../ext/scintilla/gtk/PlatGTK.cxx:17:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/gmain.h:575:8: note: declared here
  575 | void   g_get_current_time                 (GTimeVal       *result);
      |        ^~~~~~~~~~~~~~~~~~
../ext/scintilla/gtk/PlatGTK.cxx:1955:29: warning: 'void g_get_current_time(GTimeVal*)' is deprecated: Use 'g_get_real_time' instead [-Wdeprecated-declarations]
 1955 |  g_get_current_time(&curTime);
      |                             ^
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/giochannel.h:33,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib.h:54,
                 from ../ext/scintilla/gtk/PlatGTK.cxx:17:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/gmain.h:575:8: note: declared here
  575 | void   g_get_current_time                 (GTimeVal       *result);
      |        ^~~~~~~~~~~~~~~~~~
../ext/scintilla/gtk/PlatGTK.cxx: In member function 'double Scintilla::ElapsedTime::Duration(bool)':
../ext/scintilla/gtk/PlatGTK.cxx:1997:11: warning: 'GTimeVal' is deprecated: Use 'GDateTime' instead [-Wdeprecated-declarations]
 1997 |  GTimeVal curTime;
      |           ^~~~~~~
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/galloca.h:32,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib.h:30,
                 from ../ext/scintilla/gtk/PlatGTK.cxx:17:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/gtypes.h:549:26: note: declared here
  549 | typedef struct _GTimeVal GTimeVal GLIB_DEPRECATED_TYPE_IN_2_62_FOR(GDateTime);
      |                          ^~~~~~~~
../ext/scintilla/gtk/PlatGTK.cxx:1998:29: warning: 'void g_get_current_time(GTimeVal*)' is deprecated: Use 'g_get_real_time' instead [-Wdeprecated-declarations]
 1998 |  g_get_current_time(&curTime);
      |                             ^
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/giochannel.h:33,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib.h:54,
                 from ../ext/scintilla/gtk/PlatGTK.cxx:17:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/gmain.h:575:8: note: declared here
  575 | void   g_get_current_time                 (GTimeVal       *result);
      |        ^~~~~~~~~~~~~~~~~~
../ext/scintilla/gtk/PlatGTK.cxx:1998:29: warning: 'void g_get_current_time(GTimeVal*)' is deprecated: Use 'g_get_real_time' instead [-Wdeprecated-declarations]
 1998 |  g_get_current_time(&curTime);
      |                             ^
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/giochannel.h:33,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib.h:54,
                 from ../ext/scintilla/gtk/PlatGTK.cxx:17:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/gmain.h:575:8: note: declared here
  575 | void   g_get_current_time                 (GTimeVal       *result);
      |        ^~~~~~~~~~~~~~~~~~
At global scope:
cc1plus: warning: unrecognized command line option '-Wno-deprecated-register'
[18/781] Building CXX object tools/genobj/CMakeFiles/genobj.dir/genobj.cpp.oc/ExternalLexer.cxx.o
FAILED: tools/genobj/CMakeFiles/genobj.dir/genobj.cpp.o
/nix/store/w24ln4ja8i3xxfy63g9hqsnyfq4kq9mj-gcc-wrapper-9.2.0/bin/g++  -DGDK_DISABLE_DEPRECATED -DGSEAL_ENABLE -DGTK_DISABLE_DEPRECATED -DGTK_DISABLE_SINGLE_INCLUDES -DHAVE_PRCTL_H -DTIXML_USE_STL=1 -D__STDC_FORMAT_MACROS -I../plugins/migration/copytable -I../library/base -I../tools/genobj/. -I../library -I../library/grt/src -I../modules -I../generated -isystem /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0 -isystem /nix/store/d8q48xjksvh3z4a439bsa0vj973s5nd2-atk-2.34.1-dev/include/atk-1.0 -isystem /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0 -isystem /nix/store/0fsfl5zdz81d7042dpmch329q17cakvf-glib-2.62.4/lib/glib-2.0/include -isystem /nix/store/0lm1j37h1vrkfj1nr4y1gy67j9g53g70-cairo-1.16.0-dev/include/cairo -isystem /nix/store/hadkjwqirgs1n1ipnq12xaz38zx5lm1p-gdk-pixbuf-2.40.0-dev/include/gdk-pixbuf-2.0 -isystem /nix/store/i12x6b8qdrwrhxvw1a28im6lbzs52kf4-pango-1.44.7-dev/include/pango-1.0 -isystem /nix/store/xl31gc3009cdn5m6293l35662jvnmw1r-harfbuzz-2.6.4-dev/include/harfbuzz -isystem /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/unix-print -isystem /nix/store/d69dnd7w74mksj1mj38vvv8wihz89brn-gtkmm-3.24.2-dev/include/gtkmm-3.0 -isystem /nix/store/gn2n0i9yfw5w99x0npzi2yfjycx5v3p4-gtkmm-3.24.2/lib/gtkmm-3.0/include -isystem /nix/store/d69dnd7w74mksj1mj38vvv8wihz89brn-gtkmm-3.24.2-dev/include/gdkmm-3.0 -isystem /nix/store/gn2n0i9yfw5w99x0npzi2yfjycx5v3p4-gtkmm-3.24.2/lib/gdkmm-3.0/include -isystem /nix/store/21zv5wns2x5ms6lwvxmv67q4cfg0mabv-glibmm-2.62.0-dev/include/giomm-2.4 -isystem /nix/store/sjjbr8i6i1j082zgmvrqmv1m40v9y77p-glibmm-2.62.0/lib/giomm-2.4/include -isystem /nix/store/21zv5wns2x5ms6lwvxmv67q4cfg0mabv-glibmm-2.62.0-dev/include/glibmm-2.4 -isystem /nix/store/sjjbr8i6i1j082zgmvrqmv1m40v9y77p-glibmm-2.62.0/lib/glibmm-2.4/include -isystem /nix/store/g4gm7q9k7lykgr8jajc90wsl8l8lbc4v-libsigc++-2.10.1/include/sigc++-2.0 -isystem /nix/store/g4gm7q9k7lykgr8jajc90wsl8l8lbc4v-libsigc++-2.10.1/lib/sigc++-2.0/include -isystem /nix/store/n7yrvh2nly712c1l1jzkq7ndjri7ks8z-atkmm-2.28.0-dev/include/atkmm-1.6 -isystem /nix/store/k306i2dshm974p1yxjyphm290r1wlgnm-cairomm-1.12.2-dev/include/cairomm-1.0 -isystem /nix/store/ibfvzdhcblq4iccjhykahp1wc8s8p2sp-cairomm-1.12.2/lib/cairomm-1.0/include -isystem /nix/store/w303p6ks9z8crl0z4j6cxy6n6yjmmyng-pangomm-2.42.0-dev/include/pangomm-1.4 -isystem /nix/store/mcp44q13vg5lpx7mm5z5d740sixpg8mk-pangomm-2.42.0/lib/pangomm-1.4/include -isystem /nix/store/43a2f56rpbz19xq6b7jvlkqb0a7rphf9-python-2.7.17/include/python2.7 -isystem /nix/store/b3fbhfd953k7vl7pl1zhvkfm2mrbmkrw-libxml2-2.9.10-dev/include/libxml2 -O3 -DNDEBUG   -Werror -Wall -Wextra -Wno-unused-parameter -Wno-deprecated -fPIE -pie -std=gnu++14 -MD -MT tools/genobj/CMakeFiles/genobj.dir/genobj.cpp.o -MF tools/genobj/CMakeFiles/genobj.dir/genobj.cpp.o.d -o tools/genobj/CMakeFiles/genobj.dir/genobj.cpp.o -c ../tools/genobj/genobj.cpp
In file included from ../tools/genobj/genobj.cpp:31:
../library/grt/src/grt.h: In member function 'grt::DictRef& grt::DictRef::operator=(const grt::DictRef&)':
../library/grt/src/grt.h:1628:20: error: implicitly-declared 'grt::DictRef::DictRef(const grt::DictRef&)' is deprecated [-Werror=deprecated-copy]
 1628 |       DictRef tmp(o);
      |                    ^
../library/grt/src/grt.h:1627:21: note: because 'grt::DictRef' has user-provided 'grt::DictRef& grt::DictRef::operator=(const grt::DictRef&)'
 1627 |     inline DictRef &operator=(const DictRef &o) {
      |                     ^~~~~~~~
cc1plus: all warnings being treated as errors
[23/781] Building CXX object frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/widget_saver.cpp.o
FAILED: frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/widget_saver.cpp.o
/nix/store/w24ln4ja8i3xxfy63g9hqsnyfq4kq9mj-gcc-wrapper-9.2.0/bin/g++  -DGDK_DISABLE_DEPRECATED -DGSEAL_ENABLE -DGTK_DISABLE_DEPRECATED -DGTK_DISABLE_SINGLE_INCLUDES -DHAVE_PRCTL_H -DTIXML_USE_STL=1 -D__STDC_FORMAT_MACROS -Dlinux_utilities_EXPORTS -I../plugins/migration/copytable -I../library/base -I../frontend/linux/linux_utilities/. -I../library/grt/src -I../backend/wbpublic -I../generated -I../frontend/linux/workbench -I../frontend/linux/sqlide -I../ext/scintilla/include -I../ext -I../library/forms -I../library/forms/gtk -I../library/forms/gtk/src -I../generated/grti -I../library/forms/mforms -I../library/parsers -I../library/parsers/mysql -isystem /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0 -isystem /nix/store/d8q48xjksvh3z4a439bsa0vj973s5nd2-atk-2.34.1-dev/include/atk-1.0 -isystem /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0 -isystem /nix/store/0fsfl5zdz81d7042dpmch329q17cakvf-glib-2.62.4/lib/glib-2.0/include -isystem /nix/store/0lm1j37h1vrkfj1nr4y1gy67j9g53g70-cairo-1.16.0-dev/include/cairo -isystem /nix/store/hadkjwqirgs1n1ipnq12xaz38zx5lm1p-gdk-pixbuf-2.40.0-dev/include/gdk-pixbuf-2.0 -isystem /nix/store/i12x6b8qdrwrhxvw1a28im6lbzs52kf4-pango-1.44.7-dev/include/pango-1.0 -isystem /nix/store/xl31gc3009cdn5m6293l35662jvnmw1r-harfbuzz-2.6.4-dev/include/harfbuzz -isystem /nix/store/bcq2hm2d6qbn1537gbm8qgpj7dwqllmj-gtk+3-3.24.13-dev/include/gtk-3.0/unix-print -isystem /nix/store/d69dnd7w74mksj1mj38vvv8wihz89brn-gtkmm-3.24.2-dev/include/gtkmm-3.0 -isystem /nix/store/gn2n0i9yfw5w99x0npzi2yfjycx5v3p4-gtkmm-3.24.2/lib/gtkmm-3.0/include -isystem /nix/store/d69dnd7w74mksj1mj38vvv8wihz89brn-gtkmm-3.24.2-dev/include/gdkmm-3.0 -isystem /nix/store/gn2n0i9yfw5w99x0npzi2yfjycx5v3p4-gtkmm-3.24.2/lib/gdkmm-3.0/include -isystem /nix/store/21zv5wns2x5ms6lwvxmv67q4cfg0mabv-glibmm-2.62.0-dev/include/giomm-2.4 -isystem /nix/store/sjjbr8i6i1j082zgmvrqmv1m40v9y77p-glibmm-2.62.0/lib/giomm-2.4/include -isystem /nix/store/21zv5wns2x5ms6lwvxmv67q4cfg0mabv-glibmm-2.62.0-dev/include/glibmm-2.4 -isystem /nix/store/sjjbr8i6i1j082zgmvrqmv1m40v9y77p-glibmm-2.62.0/lib/glibmm-2.4/include -isystem /nix/store/g4gm7q9k7lykgr8jajc90wsl8l8lbc4v-libsigc++-2.10.1/include/sigc++-2.0 -isystem /nix/store/g4gm7q9k7lykgr8jajc90wsl8l8lbc4v-libsigc++-2.10.1/lib/sigc++-2.0/include -isystem /nix/store/n7yrvh2nly712c1l1jzkq7ndjri7ks8z-atkmm-2.28.0-dev/include/atkmm-1.6 -isystem /nix/store/k306i2dshm974p1yxjyphm290r1wlgnm-cairomm-1.12.2-dev/include/cairomm-1.0 -isystem /nix/store/ibfvzdhcblq4iccjhykahp1wc8s8p2sp-cairomm-1.12.2/lib/cairomm-1.0/include -isystem /nix/store/w303p6ks9z8crl0z4j6cxy6n6yjmmyng-pangomm-2.42.0-dev/include/pangomm-1.4 -isystem /nix/store/mcp44q13vg5lpx7mm5z5d740sixpg8mk-pangomm-2.42.0/lib/pangomm-1.4/include -isystem /nix/store/43a2f56rpbz19xq6b7jvlkqb0a7rphf9-python-2.7.17/include/python2.7 -isystem /nix/store/b3fbhfd953k7vl7pl1zhvkfm2mrbmkrw-libxml2-2.9.10-dev/include/libxml2 -isystem ../ -O3 -DNDEBUG -fPIC   -rdynamic -Werror -Wall -Wextra -Wno-unused-parameter -Wno-deprecated -std=gnu++14 -MD -MT frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/widget_saver.cpp.o -MF frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/widget_saver.cpp.o.d -o frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/widget_saver.cpp.o -c ../frontend/linux/linux_utilities/widget_saver.cpp
In file included from ../backend/wbpublic/grt/grt_manager.h:26,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../library/grt/src/grt.h: In member function 'grt::DictRef& grt::DictRef::operator=(const grt::DictRef&)':
../library/grt/src/grt.h:1628:20: error: implicitly-declared 'grt::DictRef::DictRef(const grt::DictRef&)' is deprecated [-Werror=deprecated-copy]
 1628 |       DictRef tmp(o);
      |                    ^
../library/grt/src/grt.h:1627:21: note: because 'grt::DictRef' has user-provided 'grt::DictRef& grt::DictRef::operator=(const grt::DictRef&)'
 1627 |     inline DictRef &operator=(const DictRef &o) {
      |                     ^~~~~~~~
../library/grt/src/grt.h: In member function 'grt::ListRef<grt::internal::String>& grt::ListRef<grt::internal::String>::operator=(const grt::ListRef<grt::internal::String>&)':
../library/grt/src/grt.h:1466:25: error: implicitly-declared 'grt::BaseListRef& grt::BaseListRef::operator=(const grt::BaseListRef&)' is deprecated [-Werror=deprecated-copy]
 1466 |   class MYSQLGRT_PUBLIC ListRef<internal::String> : public BaseListRef {
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~
../library/grt/src/grt.h:1088:5: note: because 'grt::BaseListRef' has user-provided 'grt::BaseListRef::BaseListRef(const grt::BaseListRef&)'
 1088 |     BaseListRef(const BaseListRef &list) : ValueRef(list) {
      |     ^~~~~~~~~~~
In file included from ../backend/wbpublic/grt/plugin_manager.h:29,
                 from ../backend/wbpublic/grt/grt_manager.h:38,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../generated/grts/structs.h: In member function 'virtual void GrtMessage::details(const StringListRef&)':
../generated/grts/structs.h:329:16: note: synthesized method 'grt::ListRef<grt::internal::String>& grt::ListRef<grt::internal::String>::operator=(const grt::ListRef<grt::internal::String>&)' first required here
  329 |     _details = value;
      |                ^~~~~
../generated/grts/structs.h: In member function 'grt::DictRef GrtLogEntry::customData() const':
../generated/grts/structs.h:450:12: error: implicitly-declared 'grt::DictRef::DictRef(const grt::DictRef&)' is deprecated [-Werror=deprecated-copy]
  450 |     return _customData;
      |            ^~~~~~~~~~~
In file included from ../backend/wbpublic/grt/grt_manager.h:26,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../library/grt/src/grt.h:1627:21: note: because 'grt::DictRef' has user-provided 'grt::DictRef& grt::DictRef::operator=(const grt::DictRef&)'
 1627 |     inline DictRef &operator=(const DictRef &o) {
      |                     ^~~~~~~~
../library/grt/src/grt.h: In member function 'grt::ListRef<GrtLogEntry>& grt::ListRef<GrtLogEntry>::operator=(const grt::ListRef<GrtLogEntry>&)':
../library/grt/src/grt.h:1214:9: error: implicitly-declared 'grt::BaseListRef& grt::BaseListRef::operator=(const grt::BaseListRef&)' is deprecated [-Werror=deprecated-copy]
 1214 |   class ListRef : public BaseListRef {
      |         ^~~~~~~
../library/grt/src/grt.h:1088:5: note: because 'grt::BaseListRef' has user-provided 'grt::BaseListRef::BaseListRef(const grt::BaseListRef&)'
 1088 |     BaseListRef(const BaseListRef &list) : ValueRef(list) {
      |     ^~~~~~~~~~~
In file included from ../backend/wbpublic/grt/plugin_manager.h:29,
                 from ../backend/wbpublic/grt/grt_manager.h:38,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../generated/grts/structs.h: In member function 'virtual void GrtLogObject::entries(const grt::ListRef<GrtLogEntry>&)':
../generated/grts/structs.h:556:16: note: synthesized method 'grt::ListRef<GrtLogEntry>& grt::ListRef<GrtLogEntry>::operator=(const grt::ListRef<GrtLogEntry>&)' first required here
  556 |     _entries = value;
      |                ^~~~~
In file included from ../backend/wbpublic/grt/plugin_manager.h:30,
                 from ../backend/wbpublic/grt/grt_manager.h:38,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../generated/grts/structs.app.h: In member function 'grt::DictRef app_Plugin::attributes() const':
../generated/grts/structs.app.h:406:12: error: implicitly-declared 'grt::DictRef::DictRef(const grt::DictRef&)' is deprecated [-Werror=deprecated-copy]
  406 |     return _attributes;
      |            ^~~~~~~~~~~
In file included from ../backend/wbpublic/grt/grt_manager.h:26,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../library/grt/src/grt.h:1627:21: note: because 'grt::DictRef' has user-provided 'grt::DictRef& grt::DictRef::operator=(const grt::DictRef&)'
 1627 |     inline DictRef &operator=(const DictRef &o) {
      |                     ^~~~~~~~
../library/grt/src/grt.h: In member function 'grt::ListRef<app_PluginInputDefinition>& grt::ListRef<app_PluginInputDefinition>::operator=(const grt::ListRef<app_PluginInputDefinition>&)':
../library/grt/src/grt.h:1214:9: error: implicitly-declared 'grt::BaseListRef& grt::BaseListRef::operator=(const grt::BaseListRef&)' is deprecated [-Werror=deprecated-copy]
 1214 |   class ListRef : public BaseListRef {
      |         ^~~~~~~
../library/grt/src/grt.h:1088:5: note: because 'grt::BaseListRef' has user-provided 'grt::BaseListRef::BaseListRef(const grt::BaseListRef&)'
 1088 |     BaseListRef(const BaseListRef &list) : ValueRef(list) {
      |     ^~~~~~~~~~~
In file included from ../backend/wbpublic/grt/plugin_manager.h:30,
                 from ../backend/wbpublic/grt/grt_manager.h:38,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../generated/grts/structs.app.h: In member function 'virtual void app_Plugin::inputValues(const grt::ListRef<app_PluginInputDefinition>&)':
../generated/grts/structs.app.h:532:20: note: synthesized method 'grt::ListRef<app_PluginInputDefinition>& grt::ListRef<app_PluginInputDefinition>::operator=(const grt::ListRef<app_PluginInputDefinition>&)' first required here
  532 |     _inputValues = value;
      |                    ^~~~~
In file included from ../backend/wbpublic/grt/grt_manager.h:26,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../library/grt/src/grt.h: In member function 'grt::ListRef<app_Plugin>& grt::ListRef<app_Plugin>::operator=(const grt::ListRef<app_Plugin>&)':
../library/grt/src/grt.h:1214:9: error: implicitly-declared 'grt::BaseListRef& grt::BaseListRef::operator=(const grt::BaseListRef&)' is deprecated [-Werror=deprecated-copy]
 1214 |   class ListRef : public BaseListRef {
      |         ^~~~~~~
../library/grt/src/grt.h:1088:5: note: because 'grt::BaseListRef' has user-provided 'grt::BaseListRef::BaseListRef(const grt::BaseListRef&)'
 1088 |     BaseListRef(const BaseListRef &list) : ValueRef(list) {
      |     ^~~~~~~~~~~
In file included from ../backend/wbpublic/grt/plugin_manager.h:30,
                 from ../backend/wbpublic/grt/grt_manager.h:38,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../generated/grts/structs.app.h: In member function 'virtual void app_PluginGroup::plugins(const grt::ListRef<app_Plugin>&)':
../generated/grts/structs.app.h:853:16: note: synthesized method 'grt::ListRef<app_Plugin>& grt::ListRef<app_Plugin>::operator=(const grt::ListRef<app_Plugin>&)' first required here
  853 |     _plugins = value;
      |                ^~~~~
In file included from ../backend/wbpublic/grt/grt_manager.h:26,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../library/grt/src/grt.h: In member function 'grt::ListRef<app_ToolbarItem>& grt::ListRef<app_ToolbarItem>::operator=(const grt::ListRef<app_ToolbarItem>&)':
../library/grt/src/grt.h:1214:9: error: implicitly-declared 'grt::BaseListRef& grt::BaseListRef::operator=(const grt::BaseListRef&)' is deprecated [-Werror=deprecated-copy]
 1214 |   class ListRef : public BaseListRef {
      |         ^~~~~~~
../library/grt/src/grt.h:1088:5: note: because 'grt::BaseListRef' has user-provided 'grt::BaseListRef::BaseListRef(const grt::BaseListRef&)'
 1088 |     BaseListRef(const BaseListRef &list) : ValueRef(list) {
      |     ^~~~~~~~~~~
In file included from ../backend/wbpublic/grt/plugin_manager.h:30,
                 from ../backend/wbpublic/grt/grt_manager.h:38,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../generated/grts/structs.app.h: In member function 'virtual void app_Toolbar::items(const grt::ListRef<app_ToolbarItem>&)':
../generated/grts/structs.app.h:945:14: note: synthesized method 'grt::ListRef<app_ToolbarItem>& grt::ListRef<app_ToolbarItem>::operator=(const grt::ListRef<app_ToolbarItem>&)' first required here
  945 |     _items = value;
      |              ^~~~~
In file included from ../backend/wbpublic/grt/grt_manager.h:26,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../library/grt/src/grt.h: In member function 'grt::ListRef<app_MenuItem>& grt::ListRef<app_MenuItem>::operator=(const grt::ListRef<app_MenuItem>&)':
../library/grt/src/grt.h:1214:9: error: implicitly-declared 'grt::BaseListRef& grt::BaseListRef::operator=(const grt::BaseListRef&)' is deprecated [-Werror=deprecated-copy]
 1214 |   class ListRef : public BaseListRef {
      |         ^~~~~~~
../library/grt/src/grt.h:1088:5: note: because 'grt::BaseListRef' has user-provided 'grt::BaseListRef::BaseListRef(const grt::BaseListRef&)'
 1088 |     BaseListRef(const BaseListRef &list) : ValueRef(list) {
      |     ^~~~~~~~~~~
In file included from ../backend/wbpublic/grt/plugin_manager.h:30,
                 from ../backend/wbpublic/grt/grt_manager.h:38,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../generated/grts/structs.app.h: In member function 'virtual void app_MenuItem::subItems(const grt::ListRef<app_MenuItem>&)':
../generated/grts/structs.app.h:1463:17: note: synthesized method 'grt::ListRef<app_MenuItem>& grt::ListRef<app_MenuItem>::operator=(const grt::ListRef<app_MenuItem>&)' first required here
 1463 |     _subItems = value;
      |                 ^~~~~
In file included from ../backend/wbpublic/grt/grt_manager.h:26,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../library/grt/src/grt.h: In member function 'grt::ListRef<app_CustomDataField>& grt::ListRef<app_CustomDataField>::operator=(const grt::ListRef<app_CustomDataField>&)':
../library/grt/src/grt.h:1214:9: error: implicitly-declared 'grt::BaseListRef& grt::BaseListRef::operator=(const grt::BaseListRef&)' is deprecated [-Werror=deprecated-copy]
 1214 |   class ListRef : public BaseListRef {
      |         ^~~~~~~
../library/grt/src/grt.h:1088:5: note: because 'grt::BaseListRef' has user-provided 'grt::BaseListRef::BaseListRef(const grt::BaseListRef&)'
 1088 |     BaseListRef(const BaseListRef &list) : ValueRef(list) {
      |     ^~~~~~~~~~~
In file included from ../backend/wbpublic/grt/plugin_manager.h:30,
                 from ../backend/wbpublic/grt/grt_manager.h:38,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../generated/grts/structs.app.h: In member function 'virtual void app_Registry::customDataFields(const grt::ListRef<app_CustomDataField>&)':
../generated/grts/structs.app.h:2215:25: note: synthesized method 'grt::ListRef<app_CustomDataField>& grt::ListRef<app_CustomDataField>::operator=(const grt::ListRef<app_CustomDataField>&)' first required here
 2215 |     _customDataFields = value;
      |                         ^~~~~
In file included from ../backend/wbpublic/grt/grt_manager.h:26,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../library/grt/src/grt.h: In member function 'grt::ListRef<app_PluginGroup>& grt::ListRef<app_PluginGroup>::operator=(const grt::ListRef<app_PluginGroup>&)':
../library/grt/src/grt.h:1214:9: error: implicitly-declared 'grt::BaseListRef& grt::BaseListRef::operator=(const grt::BaseListRef&)' is deprecated [-Werror=deprecated-copy]
 1214 |   class ListRef : public BaseListRef {
      |         ^~~~~~~
../library/grt/src/grt.h:1088:5: note: because 'grt::BaseListRef' has user-provided 'grt::BaseListRef::BaseListRef(const grt::BaseListRef&)'
 1088 |     BaseListRef(const BaseListRef &list) : ValueRef(list) {
      |     ^~~~~~~~~~~
In file included from ../backend/wbpublic/grt/plugin_manager.h:30,
                 from ../backend/wbpublic/grt/grt_manager.h:38,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../generated/grts/structs.app.h: In member function 'virtual void app_Registry::pluginGroups(const grt::ListRef<app_PluginGroup>&)':
../generated/grts/structs.app.h:2235:21: note: synthesized method 'grt::ListRef<app_PluginGroup>& grt::ListRef<app_PluginGroup>::operator=(const grt::ListRef<app_PluginGroup>&)' first required here
 2235 |     _pluginGroups = value;
      |                     ^~~~~
In file included from ../backend/wbpublic/grt/grt_manager.h:26,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../library/grt/src/grt.h: In member function 'grt::ListRef<app_Starter>& grt::ListRef<app_Starter>::operator=(const grt::ListRef<app_Starter>&)':
../library/grt/src/grt.h:1214:9: error: implicitly-declared 'grt::BaseListRef& grt::BaseListRef::operator=(const grt::BaseListRef&)' is deprecated [-Werror=deprecated-copy]
 1214 |   class ListRef : public BaseListRef {
      |         ^~~~~~~
../library/grt/src/grt.h:1088:5: note: because 'grt::BaseListRef' has user-provided 'grt::BaseListRef::BaseListRef(const grt::BaseListRef&)'
 1088 |     BaseListRef(const BaseListRef &list) : ValueRef(list) {
      |     ^~~~~~~~~~~
In file included from ../backend/wbpublic/grt/plugin_manager.h:30,
                 from ../backend/wbpublic/grt/grt_manager.h:38,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../generated/grts/structs.app.h: In member function 'virtual void app_Starters::custom(const grt::ListRef<app_Starter>&)':
../generated/grts/structs.app.h:2652:15: note: synthesized method 'grt::ListRef<app_Starter>& grt::ListRef<app_Starter>::operator=(const grt::ListRef<app_Starter>&)' first required here
 2652 |     _custom = value;
      |               ^~~~~
../generated/grts/structs.app.h: In member function 'grt::DictRef app_Options::commonOptions() const':
../generated/grts/structs.app.h:2758:12: error: implicitly-declared 'grt::DictRef::DictRef(const grt::DictRef&)' is deprecated [-Werror=deprecated-copy]
 2758 |     return _commonOptions;
      |            ^~~~~~~~~~~~~~
In file included from ../backend/wbpublic/grt/grt_manager.h:26,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../library/grt/src/grt.h:1627:21: note: because 'grt::DictRef' has user-provided 'grt::DictRef& grt::DictRef::operator=(const grt::DictRef&)'
 1627 |     inline DictRef &operator=(const DictRef &o) {
      |                     ^~~~~~~~
In file included from ../backend/wbpublic/grt/plugin_manager.h:30,
                 from ../backend/wbpublic/grt/grt_manager.h:38,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../generated/grts/structs.app.h: In member function 'grt::DictRef app_Options::options() const':
../generated/grts/structs.app.h:2794:12: error: implicitly-declared 'grt::DictRef::DictRef(const grt::DictRef&)' is deprecated [-Werror=deprecated-copy]
 2794 |     return _options;
      |            ^~~~~~~~
In file included from ../backend/wbpublic/grt/grt_manager.h:26,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../library/grt/src/grt.h:1627:21: note: because 'grt::DictRef' has user-provided 'grt::DictRef& grt::DictRef::operator=(const grt::DictRef&)'
 1627 |     inline DictRef &operator=(const DictRef &o) {
      |                     ^~~~~~~~
../library/grt/src/grt.h: In member function 'grt::ListRef<app_PaperType>& grt::ListRef<app_PaperType>::operator=(const grt::ListRef<app_PaperType>&)':
../library/grt/src/grt.h:1214:9: error: implicitly-declared 'grt::BaseListRef& grt::BaseListRef::operator=(const grt::BaseListRef&)' is deprecated [-Werror=deprecated-copy]
 1214 |   class ListRef : public BaseListRef {
      |         ^~~~~~~
../library/grt/src/grt.h:1088:5: note: because 'grt::BaseListRef' has user-provided 'grt::BaseListRef::BaseListRef(const grt::BaseListRef&)'
 1088 |     BaseListRef(const BaseListRef &list) : ValueRef(list) {
      |     ^~~~~~~~~~~
In file included from ../backend/wbpublic/grt/plugin_manager.h:30,
                 from ../backend/wbpublic/grt/grt_manager.h:38,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../generated/grts/structs.app.h: In member function 'virtual void app_Options::paperTypes(const grt::ListRef<app_PaperType>&)':
../generated/grts/structs.app.h:2820:19: note: synthesized method 'grt::ListRef<app_PaperType>& grt::ListRef<app_PaperType>::operator=(const grt::ListRef<app_PaperType>&)' first required here
 2820 |     _paperTypes = value;
      |                   ^~~~~
../generated/grts/structs.app.h: In member function 'grt::DictRef app_Document::customData() const':
../generated/grts/structs.app.h:3340:12: error: implicitly-declared 'grt::DictRef::DictRef(const grt::DictRef&)' is deprecated [-Werror=deprecated-copy]
 3340 |     return _customData;
      |            ^~~~~~~~~~~
In file included from ../backend/wbpublic/grt/grt_manager.h:26,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../library/grt/src/grt.h:1627:21: note: because 'grt::DictRef' has user-provided 'grt::DictRef& grt::DictRef::operator=(const grt::DictRef&)'
 1627 |     inline DictRef &operator=(const DictRef &o) {
      |                     ^~~~~~~~
In file included from ../backend/wbpublic/grt/plugin_manager.h:30,
                 from ../backend/wbpublic/grt/grt_manager.h:38,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../generated/grts/structs.app.h: In member function 'grt::DictRef app_Application::customData() const':
../generated/grts/structs.app.h:3455:12: error: implicitly-declared 'grt::DictRef::DictRef(const grt::DictRef&)' is deprecated [-Werror=deprecated-copy]
 3455 |     return _customData;
      |            ^~~~~~~~~~~
In file included from ../backend/wbpublic/grt/grt_manager.h:26,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../library/grt/src/grt.h:1627:21: note: because 'grt::DictRef' has user-provided 'grt::DictRef& grt::DictRef::operator=(const grt::DictRef&)'
 1627 |     inline DictRef &operator=(const DictRef &o) {
      |                     ^~~~~~~~
In file included from ../backend/wbpublic/grt/plugin_manager.h:30,
                 from ../backend/wbpublic/grt/grt_manager.h:38,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../generated/grts/structs.app.h: In member function 'grt::DictRef app_Application::state() const':
../generated/grts/structs.app.h:3580:12: error: implicitly-declared 'grt::DictRef::DictRef(const grt::DictRef&)' is deprecated [-Werror=deprecated-copy]
 3580 |     return _state;
      |            ^~~~~~
In file included from ../backend/wbpublic/grt/grt_manager.h:26,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../library/grt/src/grt.h:1627:21: note: because 'grt::DictRef' has user-provided 'grt::DictRef& grt::DictRef::operator=(const grt::DictRef&)'
 1627 |     inline DictRef &operator=(const DictRef &o) {
      |                     ^~~~~~~~
In file included from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../backend/wbpublic/grt/grt_manager.h: At global scope:
../backend/wbpublic/grt/grt_manager.h:52:16: warning: 'GTimeVal' is deprecated: Use 'GDateTime' instead [-Wdeprecated-declarations]
   52 |       GTimeVal next_trigger;
      |                ^~~~~~~~~~~~
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/galloca.h:32,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib.h:30,
                 from ../library/base/base/log.h:78,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:24:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/gtypes.h:549:26: note: declared here
  549 | typedef struct _GTimeVal GTimeVal GLIB_DEPRECATED_TYPE_IN_2_62_FOR(GDateTime);
      |                          ^~~~~~~~
In file included from ../frontend/linux/linux_utilities/widget_saver.cpp:28:
../backend/wbpublic/grt/grt_manager.h:59:56: warning: 'GTimeVal' is deprecated: Use 'GDateTime' instead [-Wdeprecated-declarations]
   59 |       double delay_for_next_trigger(const GTimeVal &now);
      |                                                        ^
In file included from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/galloca.h:32,
                 from /nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib.h:30,
                 from ../library/base/base/log.h:78,
                 from ../frontend/linux/linux_utilities/widget_saver.cpp:24:
/nix/store/shb0k6nar3wvczkp56pk9lz7f25sbjpx-glib-2.62.4-dev/include/glib-2.0/glib/gtypes.h:549:26: note: declared here
  549 | typedef struct _GTimeVal GTimeVal GLIB_DEPRECATED_TYPE_IN_2_62_FOR(GDateTime);
      |                          ^~~~~~~~
cc1plus: all warnings being treated as errors
[25/781] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/Document.cxx.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/xijdl1dh44jrlyc412yh23dfzg3jba0r-mysql-workbench-8.0.15.drv' failed with exit code 1
error: build of '/nix/store/xijdl1dh44jrlyc412yh23dfzg3jba0r-mysql-workbench-8.0.15.drv' failed
```
and with exit code `100`.

**Screenshots**
n/a

**Additional context**
n/a

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.98, NixOS, 19.09.1957.57c35c63004 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1957.57c35c63004"`
 - channels(das-g): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- "mysql-workbench"

# a list of nixos modules affected by the problem
module:
# ???
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78770
