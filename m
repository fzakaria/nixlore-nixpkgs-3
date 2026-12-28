From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.numba-cuda: serialize opaque CUDA IPC handles
Date: Mon, 28 Dec 2026 16:52:23 +0000
Message-ID: <608576.patch.6f15da0bafb2@nixpkgs.nixlore.dev>
In-Reply-To: <608576@nixpkgs.nixlore.dev>
References: <608576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608576/commits/6f15da0bafb256ce22998e9b0711651e022b1db9
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../python-modules/numba-cuda/default.nix     |  2 +
 .../numba-cuda/opaque-ipc-handle.patch        | 90 +++++++++++++++++++
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/development/python-modules/numba-cuda/opaque-ipc-handle.patch

diff --git a/pkgs/development/python-modules/numba-cuda/default.nix b/pkgs/development/python-modules/numba-cuda/default.nix
index 78c311f35f97..a94840e30273 100644
--- a/pkgs/development/python-modules/numba-cuda/default.nix
+++ b/pkgs/development/python-modules/numba-cuda/default.nix
@@ -65,6 +65,8 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   patches = [
     # https://github.com/NVIDIA/numba-cuda/pull/941
     ./shared-cache-stamps.patch
+    # https://github.com/NVIDIA/numba-cuda/pull/942
+    ./opaque-ipc-handle.patch
     # Resolve the CUDA components from the store instead of walking a toolkit root, which nixpkgs
     # does not have. Mirrors `cuda-bindings`' `patch-nvidia-libs-paths_*.patch`.
     (replaceVars ./nvidia-libs-paths.patch {
diff --git a/pkgs/development/python-modules/numba-cuda/opaque-ipc-handle.patch b/pkgs/development/python-modules/numba-cuda/opaque-ipc-handle.patch
new file mode 100644
index 000000000000..cf008e58ad23
--- /dev/null
+++ b/pkgs/development/python-modules/numba-cuda/opaque-ipc-handle.patch
@@ -0,0 +1,90 @@
+diff --git a/numba_cuda/numba/cuda/api.py b/numba_cuda/numba/cuda/api.py
+index 31688d6..6201513 100644
+--- a/numba_cuda/numba/cuda/api.py
++++ b/numba_cuda/numba/cuda/api.py
+@@ -276,11 +276,7 @@ def open_ipc_array(handle, shape, dtype, strides=None, offset=0):
+     dtype = np.dtype(dtype)
+     # compute size
+     size = np.prod(shape) * dtype.itemsize
+-    # manually recreate the IPC mem handle
+-    driver_handle = driver.binding.CUipcMemHandle()
+-    driver_handle.reserved = handle
+-    # use *IpcHandle* to open the IPC memory
+-    ipchandle = driver.IpcHandle(None, driver_handle, size, offset=offset)
++    ipchandle = driver.IpcHandle._rebuild(handle, size, None, offset)
+     yield ipchandle.open_array(
+         current_context(), shape=shape, strides=strides, dtype=dtype
+     )
+diff --git a/numba_cuda/numba/cuda/cudadrv/driver.py b/numba_cuda/numba/cuda/cudadrv/driver.py
+index a981d61..4023cb2 100644
+--- a/numba_cuda/numba/cuda/cudadrv/driver.py
++++ b/numba_cuda/numba/cuda/cudadrv/driver.py
+@@ -1578,12 +1578,19 @@ class IpcHandle:
+         self._impl.close()
+         self._impl = None
+
++    def __bytes__(self):
++        handle = self.handle
++        if isinstance(handle, binding.CUipcMemHandle):
++            return ctypes.string_at(handle.getPtr(), binding.CU_IPC_HANDLE_SIZE)
++        data = bytes(memoryview(getattr(handle, "reserved", handle)))
++        if len(data) != binding.CU_IPC_HANDLE_SIZE:
++            raise ValueError("Invalid CUDA IPC handle size")
++        return data
++
+     def __reduce__(self):
+-        # Preprocess the IPC handle, which is defined as a byte array.
+-        preprocessed_handle = self.handle.reserved
+         args = (
+             self.__class__,
+-            preprocessed_handle,
++            bytes(self),
+             self.size,
+             self.source_info,
+             self.offset,
+@@ -1592,8 +1599,13 @@ class IpcHandle:
+
+     @classmethod
+     def _rebuild(cls, handle_ary, size, source_info, offset):
++        if len(handle_ary) != binding.CU_IPC_HANDLE_SIZE:
++            raise ValueError("Invalid CUDA IPC handle size")
++        data = bytes(x + 256 if -128 <= x < 0 else x for x in handle_ary)
++        if len(data) != binding.CU_IPC_HANDLE_SIZE:
++            raise ValueError("Invalid CUDA IPC handle size")
+         handle = binding.CUipcMemHandle()
+-        handle.reserved = handle_ary
++        ctypes.memmove(handle.getPtr(), data, len(data))
+         return cls(
+             base=None,
+             handle=handle,
+diff --git a/numba_cuda/numba/cuda/tests/cudapy/test_ipc.py b/numba_cuda/numba/cuda/tests/cudapy/test_ipc.py
+index f22eec2..d843d86 100644
+--- a/numba_cuda/numba/cuda/tests/cudapy/test_ipc.py
++++ b/numba_cuda/numba/cuda/tests/cudapy/test_ipc.py
+@@ -93,7 +93,7 @@ class TestIpcMemory(CUDAIpcTestCase):
+         ipch = ctx.get_ipc_handle(devarr.gpu_data)
+
+         # manually prepare for serialization as bytes
+-        handle_bytes = ipch.handle.reserved
++        handle_bytes = bytes(ipch)
+         size = ipch.size
+
+         # spawn new process for testing
+@@ -131,7 +131,7 @@ class TestIpcMemory(CUDAIpcTestCase):
+         self.assertIs(ipch_recon.base, None)
+         self.assertEqual(ipch_recon.size, ipch.size)
+
+-        self.assertEqual(ipch_recon.handle.reserved, ipch.handle.reserved)
++        self.assertEqual(bytes(ipch_recon), bytes(ipch))
+
+         # spawn new process for testing
+         fut = self.exe.submit(
+@@ -220,7 +220,7 @@ class TestIpcStaged(CUDAIpcTestCase):
+         buf = pickle.dumps(ipch)
+         ipch_recon = pickle.loads(buf)
+         self.assertIs(ipch_recon.base, None)
+-        self.assertEqual(ipch_recon.handle.reserved, ipch.handle.reserved)
++        self.assertEqual(bytes(ipch_recon), bytes(ipch))
+         self.assertEqual(ipch_recon.size, ipch.size)
+
+         # Test on every CUDA devices
