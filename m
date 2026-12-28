From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-core.gpuCheck: limit mocked fstat failures to the cache file
Date: Mon, 28 Dec 2026 16:26:26 +0000
Message-ID: <608558.patch.c05ad5b60407@nixpkgs.nixlore.dev>
In-Reply-To: <608558@nixpkgs.nixlore.dev>
References: <608558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608558/commits/c05ad5b60407652f48cf11d19f57c7ca1f8e5f06
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 .../python-modules/cuda-core/default.nix          |  2 ++
 .../limit-fstat-failure-to-cache-fd.patch         | 15 +++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/python-modules/cuda-core/limit-fstat-failure-to-cache-fd.patch

diff --git a/pkgs/development/python-modules/cuda-core/default.nix b/pkgs/development/python-modules/cuda-core/default.nix
index e4f8885511ab..9ef2b86c9d38 100644
--- a/pkgs/development/python-modules/cuda-core/default.nix
+++ b/pkgs/development/python-modules/cuda-core/default.nix
@@ -64,6 +64,8 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     # root. Point them at the separate CCCL and runtime header prefixes instead. Only when testing, so that the package
     # itself doesn't depend on CCCL.
     lib.optionals finalAttrs.doInstallCheck [
+      # https://github.com/NVIDIA/cuda-python/issues/3903
+      ./limit-fstat-failure-to-cache-fd.patch
       (replaceVars ./cuda-include-paths.patch {
         cccl = "${lib.getInclude cudaPackages.cccl}/include";
         cudartInclude = "${lib.getInclude cudaPackages.cuda_cudart}/include";
diff --git a/pkgs/development/python-modules/cuda-core/limit-fstat-failure-to-cache-fd.patch b/pkgs/development/python-modules/cuda-core/limit-fstat-failure-to-cache-fd.patch
new file mode 100644
index 000000000000..df98ca8aff80
--- /dev/null
+++ b/pkgs/development/python-modules/cuda-core/limit-fstat-failure-to-cache-fd.patch
@@ -0,0 +1,15 @@
+--- a/tests/test_program_cache.py
++++ b/tests/test_program_cache.py
+@@ -2163,9 +2163,11 @@
+             closed_fds.append(fd)
+             return real_close(fd)
+
+-        # os.fstat runs only in the atime bump here; the wrapper forces and confirms the swallowed failure.
+         fstat_calls = []
++        real_fstat = _os.fstat
+
+         def _failing_fstat(fd):
++            if fd not in opened_fds or fd in closed_fds:
++                return real_fstat(fd)
+             fstat_calls.append(fd)
+             raise OSError("fstat refused")
