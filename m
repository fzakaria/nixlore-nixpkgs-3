From: "gothpony" <373143378+ihatemicroslop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] triton-cpu: fix treefmt issues
Date: Tue, 29 Dec 2026 00:07:05 +0000
Message-ID: <608739.patch.877b852d21cc@nixpkgs.nixlore.dev>
In-Reply-To: <608739@nixpkgs.nixlore.dev>
References: <608739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608739/commits/877b852d21ccd873ecddf9565494078ad94b956d
X-GitHub-Login: ihatemicroslop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229000705.SPbBN6U_G7g9jthcW_b8h-RcY6HXccLnazcBrP9_g-0@z>

---
 pkgs/development/python-modules/triton-cpu/default.nix | 2 +-
 pkgs/top-level/python-packages.nix                     | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/triton-cpu/default.nix b/pkgs/development/python-modules/triton-cpu/default.nix
index 5c03d81c0bb6..c2f62ca87a9f 100644
--- a/pkgs/development/python-modules/triton-cpu/default.nix
+++ b/pkgs/development/python-modules/triton-cpu/default.nix
@@ -103,7 +103,7 @@ buildPythonPackage (finalAttrs: {
 
     substituteInPlace pyproject.toml \
     --replace-fail 'cmake>=3.20,<4.0' 'cmake>=3.20' \
-    --replace-fail 'nanobind==2.10.2' 'nanobind' 
+    --replace-fail 'nanobind==2.10.2' 'nanobind'
   '';
   pythonImportsCheck = [ "triton" ];
 })
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0f47c30cad58..bfa1f0fb971e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21757,9 +21757,10 @@ self: super: with self; {
 
   triton-bin = callPackage ../development/python-modules/triton/bin.nix { };
 
-  triton-cuda = self.triton.override { cudaSupport = true; };
   triton-cpu = callPackage ../development/python-modules/triton-cpu { };
 
+  triton-cuda = self.triton.override { cudaSupport = true; };
+
   triton-kernels = callPackage ../development/python-modules/triton-kernels { };
 
   triton-no-cuda = self.triton.override { cudaSupport = false; };
