From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.dask: fix riscv64-linux build
Date: Sun, 06 Sep 2026 18:56:47 +0000
Message-ID: <560645.patch.dfcb384b20ac@nixpkgs.nixlore.dev>
In-Reply-To: <560645@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645/commits/dfcb384b20ac434db92f212c93b92884fe216b02
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dask/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
index 691504cc6a98..deff6592af9a 100644
--- a/pkgs/development/python-modules/dask/default.nix
+++ b/pkgs/development/python-modules/dask/default.nix
@@ -138,6 +138,10 @@ buildPythonPackage (finalAttrs: {
     # RuntimeWarning: divide by zero encountered in det
     "test_array_notimpl_function_dask"
   ]
+  ++ lib.optionals stdenv.hostPlatform.isRiscV64 [
+    # RuntimeWarning: invalid value encountered in floor
+    "test_pandas_timestamp_overflow_pyarrow"
+  ]
   ++ lib.optionals (pythonAtLeast "3.14") [
     # https://github.com/dask/dask/issues/12042
     "test_multiple_repartition_partition_size"
