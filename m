From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: h5py fails to build, but hasn't been changed
Date: Tue, 20 Jan 2015 13:50:29 +0000
Message-ID: <5854.c70655511@nixpkgs.nixlore.dev>
In-Reply-To: <5854@nixpkgs.nixlore.dev>
References: <5854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5854#issuecomment-70655511
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, mid last year [someone else had the same issue](https://groups.google.com/forum/#!topic/h5py/lNXBrqJj8kc). Apparently it is related to how runtime dependencies are handled in distutils. H5Py [uses the `runtime_library_dirs` option](https://github.com/h5py/h5py/blob/9bd0310102335440241ca876920c6410815995bc/setup_build.py#L98) to make hdf5 a runtime dependency. Distutils interprets this option differently for different compilers. In the case of GCC [it should use the proper `-Wl` flags](https://github.com/python/cpython/blob/c7688b44387d116522ff53c0927169db45969f0e/Lib/distutils/unixccompiler.py#L235-L245). However, distutils tries to [identify GCC](https://github.com/python/cpython/blob/c7688b44387d116522ff53c0927169db45969f0e/Lib/distutils/unixccompiler.py#L207) simply by [comparing against the value of `$CC`](https://github.com/python/cpython/blob/c7688b44387d116522ff53c0927169db45969f0e/Lib/distutils/unixccompiler.py#L224). However, it seems like [this commit](https://github.com/NixOS/nixpkgs/commit/3e1fdb7a35369440dc624f74af24a13fb2be7708) made it so that `$CC` will be set to `cc`. Meaning that distutils [will default to the `-R` flag](https://github.com/python/cpython/blob/c7688b44387d116522ff53c0927169db45969f0e/Lib/distutils/unixccompiler.py#L250). Am I right with that assessment?

Is this now a distutils issue for mis-identifying GCC, or is this an h5py issue for relying on distutils through `runtime_library_dirs`, or is this a nixpkgs issue for seting `$CC=cc`?

---

Anyway, [someone else found a work-around](http://bytes.com/topic/python/answers/23331-rpath-setup-py) which is to scrap the `runtime_library_dirs` option, and instead supply `extra_link_args` manually. The following patch applies that work-around.

```
diff --git a/setup_build.py b/setup_build.py
index 7a73379..1f39243 100644
--- a/setup_build.py
+++ b/setup_build.py
@@ -95,7 +95,8 @@ class h5py_build_ext(build_ext):

         # TODO: should this only be done on UNIX?
         if os.name != 'nt':
-            settings['runtime_library_dirs'] = settings['library_dirs']
+            settings['extra_link_args'] = map(lambda lib: '-Wl,-rpath,' + lib,
+                                              settings['library_dirs'])

         def make_extension(module):
             sources = [localpath('h5py', module+'.pyx')] + EXTRA_SRC.get(module, [])
```
