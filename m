From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.blosc2: 4.17.0 -> 4.18.0
Date: Thu, 31 Dec 2026 13:25:01 +0000
Message-ID: <609827.patch.9b2568cc8c40@nixpkgs.nixlore.dev>
In-Reply-To: <609827@nixpkgs.nixlore.dev>
References: <609827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609827/commits/9b2568cc8c406967063a722b2e7f58ba0ae3ebb9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/blosc2/default.nix         | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/blosc2/default.nix b/pkgs/development/python-modules/blosc2/default.nix
index 60056bf2a330..b92dd60d9086 100644
--- a/pkgs/development/python-modules/blosc2/default.nix
+++ b/pkgs/development/python-modules/blosc2/default.nix
@@ -20,15 +20,14 @@
   ndindex,
   numexpr,
   numpy,
-  httpx,
   threadpoolctl,
-  pydantic,
   rich,
 
   # optional dependencies
   fsspec,
   h5py,
   hdf5plugin,
+  httpx,
   matplotlib,
   pillow,
   pyarrow,
@@ -56,7 +55,7 @@ let
 in
 buildPythonPackage rec {
   pname = "blosc2";
-  version = "4.17.0";
+  version = "4.18.0";
   pyproject = true;
 
   srcs = [
@@ -64,7 +63,7 @@ buildPythonPackage rec {
       owner = "Blosc";
       repo = "python-blosc2";
       tag = "v${version}";
-      hash = "sha256-j8LAKT2b/fsDH6Qt1T/nV33eXzFe12Knx5kbLuPnhIk=";
+      hash = "sha256-V/N5cSw9jUHoTzxhZZ0E/dRaceHkpRY0+2OKLuvyzYw=";
     })
     (fetchFromGitHub {
       name = "miniexpr";
@@ -157,11 +156,8 @@ buildPythonPackage rec {
     numexpr
     numpy
     threadpoolctl
-    pydantic
     rich
-    httpx
-  ]
-  ++ httpx.optional-dependencies.http2;
+  ];
 
   nativeCheckInputs = [
     aiohttp
@@ -175,6 +171,7 @@ buildPythonPackage rec {
     textual
     textual-plotext
   ]
+  ++ optional-dependencies.remote
   ++ lib.optionals runTorchTests [ torch ];
 
   disabledTestMarks = [
@@ -216,8 +213,8 @@ buildPythonPackage rec {
   optional-dependencies = rec {
     fsspec = [
       fsspec
-      fsspec.optional-dependencies.http
-    ];
+    ]
+    ++ fsspec.optional-dependencies.http;
     hdf5 = [
       h5py
       hdf5plugin
@@ -230,6 +227,10 @@ buildPythonPackage rec {
       matplotlib
     ];
     parquet = [ pyarrow ];
+    remote = [
+      httpx
+    ]
+    ++ httpx.optional-dependencies.http2;
     tui = [
       textual
       textual-plotext
