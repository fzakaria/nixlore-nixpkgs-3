From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.palace: fix build with Cython 3
Date: Tue, 29 Dec 2026 10:23:46 +0000
Message-ID: <608869.patch.81e1baab9da3@nixpkgs.nixlore.dev>
In-Reply-To: <608869@nixpkgs.nixlore.dev>
References: <608869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608869/commits/81e1baab9da336b7a743e7b0355454e98c6d4189
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229102346.mAe8h7wYDrO1pLeFGlwa4irAcn_d0pa-0hG2yPvWJMw@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../python-modules/palace/cython-3.patch      | 68 +++++++++++++++++++
 .../python-modules/palace/default.nix         |  7 +-
 2 files changed, 73 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/palace/cython-3.patch

diff --git a/pkgs/development/python-modules/palace/cython-3.patch b/pkgs/development/python-modules/palace/cython-3.patch
new file mode 100644
index 000000000000..759d6db511be
--- /dev/null
+++ b/pkgs/development/python-modules/palace/cython-3.patch
@@ -0,0 +1,68 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Tue, 29 Dec 2026 01:07:26 -0300
+Subject: [PATCH] Support Cython 3
+
+---
+ setup.py       | 1 +
+ src/alure.pxd  | 6 +++---
+ src/palace.pyx | 5 +++--
+ 3 files changed, 7 insertions(+), 5 deletions(-)
+
+diff --git a/setup.py b/setup.py
+index a23e237..fb06de8 100755
+--- a/setup.py
++++ b/setup.py
+@@ -93,4 +93,5 @@ setup(cmdclass=dict(build_ext=BuildAlure2Ext, clean=CleanCppToo),
+                     extra_compile_args=[CPPSTD], language='c++'),
+           compiler_directives=dict(
+               binding=True, linetrace=TRACE, language_level='3str',
++              legacy_implicit_noexcept=True,
+               c_string_type='str', c_string_encoding='utf8')))
+diff --git a/src/alure.pxd b/src/alure.pxd
+index 603f567..c9a2267 100644
+--- a/src/alure.pxd
++++ b/src/alure.pxd
+@@ -289,7 +289,7 @@ cdef extern from 'alure2.h' namespace 'alure' nogil:
+         void set_async_wake_interval 'setAsyncWakeInterval'(milliseconds) except +
+         milliseconds get_async_wake_interval 'getAsyncWakeInterval'() except +
+ 
+-        shared_ptr[Decoder] create_decoder 'createDecoder'(string) except +
++        shared_ptr[Decoder] create_decoder 'createDecoder'(const string&) except +
+ 
+         boolean is_supported 'isSupported'(ChannelConfig, SampleType) except +
+ 
+@@ -297,8 +297,8 @@ cdef extern from 'alure2.h' namespace 'alure' nogil:
+         int get_default_resampler_index 'getDefaultResamplerIndex'() except +
+ 
+         void precache_buffers_async 'precacheBuffersAsync'(vector[StringView]) except +
+-        Buffer create_buffer_from 'createBufferFrom'(string, shared_ptr[Decoder]) except +
+-        Buffer find_buffer 'findBuffer'(string) except +
++        Buffer create_buffer_from 'createBufferFrom'(const string&, shared_ptr[Decoder]) except +
++        Buffer find_buffer 'findBuffer'(const string&) except +
+         void remove_buffer 'removeBuffer'(string) except +
+         void remove_buffer 'removeBuffer'(Buffer) except +
+ 
+diff --git a/src/palace.pyx b/src/palace.pyx
+index 794ed74..c812ff6 100644
+--- a/src/palace.pyx
++++ b/src/palace.pyx
+@@ -103,7 +103,7 @@ from libcpp cimport bool as boolean, nullptr
+ from libcpp.memory cimport (make_unique, unique_ptr,    # noqa
+                             shared_ptr, static_pointer_cast)
+ from libcpp.string cimport string
+-from libcpp.utility cimport pair
++from libcpp.utility cimport move, pair
+ from libcpp.vector cimport vector
+ from std cimport istream, milliseconds, streambuf
+ 
+@@ -2878,7 +2878,8 @@ cdef cppclass CppFileIOFactory(alure.BaseFileIOFactory):
+         Py_DECREF(pyo)
+ 
+     unique_ptr[istream] open_file(const string& name):
+-        return make_unique[istream](new CppStreamBuf(pyo(name), buffer_size))
++        return move(make_unique[istream](
++            new CppStreamBuf(pyo(name), buffer_size)))
+ 
+ 
+ cdef class MessageHandler:
diff --git a/pkgs/development/python-modules/palace/default.nix b/pkgs/development/python-modules/palace/default.nix
index 94b1f228d953..accc9bf76a80 100644
--- a/pkgs/development/python-modules/palace/default.nix
+++ b/pkgs/development/python-modules/palace/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromSourcehut,
   cmake,
-  cython_0,
+  cython,
   setuptools,
   alure2,
 }:
@@ -20,6 +20,9 @@ buildPythonPackage rec {
     hash = "sha256-kt0Wc3XRQrSug6k2gwH1WetUWWz8AmT+Nm+FTXwZFfw=";
   };
 
+  # Upstream is inactive since 2021 and only supports Cython 0.29
+  patches = [ ./cython-3.patch ];
+
   # Nix uses Release CMake configuration instead of what is assumed by palace.
   postPatch = ''
     substituteInPlace CMakeLists.txt \
@@ -29,7 +32,7 @@ buildPythonPackage rec {
 
   build-system = [
     cmake
-    cython_0
+    cython
     setuptools
   ];
 
