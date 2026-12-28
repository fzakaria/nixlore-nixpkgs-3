From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.numba-cuda: share source stamps with Numba 0.68
Date: Mon, 28 Dec 2026 16:52:22 +0000
Message-ID: <608576.patch.9d5ff79d0a59@nixpkgs.nixlore.dev>
In-Reply-To: <608576@nixpkgs.nixlore.dev>
References: <608576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608576/commits/9d5ff79d0a59a9ecdf4148d5eba191351907983f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../python-modules/numba-cuda/default.nix     |  2 +
 .../numba-cuda/shared-cache-stamps.patch      | 55 +++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/numba-cuda/shared-cache-stamps.patch

diff --git a/pkgs/development/python-modules/numba-cuda/default.nix b/pkgs/development/python-modules/numba-cuda/default.nix
index 6428a264e7d0..78c311f35f97 100644
--- a/pkgs/development/python-modules/numba-cuda/default.nix
+++ b/pkgs/development/python-modules/numba-cuda/default.nix
@@ -63,6 +63,8 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   };
 
   patches = [
+    # https://github.com/NVIDIA/numba-cuda/pull/941
+    ./shared-cache-stamps.patch
     # Resolve the CUDA components from the store instead of walking a toolkit root, which nixpkgs
     # does not have. Mirrors `cuda-bindings`' `patch-nvidia-libs-paths_*.patch`.
     (replaceVars ./nvidia-libs-paths.patch {
diff --git a/pkgs/development/python-modules/numba-cuda/shared-cache-stamps.patch b/pkgs/development/python-modules/numba-cuda/shared-cache-stamps.patch
new file mode 100644
index 000000000000..c6ae12fec8cd
--- /dev/null
+++ b/pkgs/development/python-modules/numba-cuda/shared-cache-stamps.patch
@@ -0,0 +1,55 @@
+From f4966356c83a303a1c8aa02277a532b41ac14d3a Mon Sep 17 00:00:00 2001
+From: isVoid <13521008+isVoid@users.noreply.github.com>
+Date: Thu, 1 Oct 2026 22:10:22 +0000
+Subject: [PATCH] Fix shared cache source stamps with Numba 0.68
+
+---
+ numba_cuda/numba/cuda/core/caching.py | 22 ++++++++--------------
+ 1 file changed, 8 insertions(+), 14 deletions(-)
+
+diff --git a/numba_cuda/numba/cuda/core/caching.py b/numba_cuda/numba/cuda/core/caching.py
+index 549a0ce..ad1e8a0 100644
+--- a/numba_cuda/numba/cuda/core/caching.py
++++ b/numba_cuda/numba/cuda/core/caching.py
+@@ -16,4 +16,5 @@ import tempfile
+ import sys
+
++from numba.core import caching as numba_caching
+ from numba.cuda.misc.appdirs import AppDirs
+ from pathlib import Path
+@@ -421,11 +422,6 @@ class _SourceFileBackedLocatorMixin:
+
+     def get_source_stamp(self):
+-        if getattr(sys, "frozen", False):
+-            st = os.stat(sys.executable)
+-        else:
+-            st = os.stat(self._py_file)
+-        # We use both timestamp and size as some filesystems only have second
+-        # granularity.
+-        return st.st_mtime, st.st_size
++        upstream_mixin = numba_caching._SourceFileBackedLocatorMixin
++        return upstream_mixin.get_source_stamp(self)
+
+     def get_disambiguator(self):
+@@ -470,11 +466,6 @@ class _SourceFileBackedLocatorMixin:
+
+     def get_source_stamp(self):
+-        if getattr(sys, "frozen", False):
+-            st = os.stat(sys.executable)
+-        else:
+-            st = os.stat(self._py_file)
+-        # We use both timestamp and size as some filesystems only have second
+-        # granularity.
+-        return st.st_mtime, st.st_size
++        upstream_mixin = numba_caching._SourceFileBackedLocatorMixin
++        return upstream_mixin.get_source_stamp(self)
+
+     def get_disambiguator(self):
+@@ -661,4 +652,7 @@ class _ZipCacheLocator(_SourceFileBackedLocatorMixin, _CacheLocator):
+
+     def get_source_stamp(self):
++        upstream_locator = getattr(numba_caching, "ZipCacheLocator", None)
++        if upstream_locator is not None:
++            return upstream_locator.get_source_stamp(self)
+         st = os.stat(self._zip_path)
+         return st.st_mtime, st.st_size
