From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cupy: Move cudatoolkit to propagatedNativeBuildInputs to fix Thrust
Date: Tue, 14 Jan 2020 23:27:24 +0000
Message-ID: <77708.patch.2c8b9b33b885@nixpkgs.nixlore.dev>
In-Reply-To: <77708@nixpkgs.nixlore.dev>
References: <77708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77708/commits/2c8b9b33b885f5383cb6d83d9d697f919f3fd736
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nvcc binary needs to be found in PATH at build time for Thrust
support to be enabled.

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/development/python-modules/cupy/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index 5426a609449d..04c37171fa39 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -18,8 +18,11 @@ buildPythonPackage rec {
     mock
   ];
 
-  propagatedBuildInputs = [
+  propagatedNativeBuildInputs = [
     cudatoolkit
+  ];
+
+  propagatedBuildInputs = [
     cudnn
     linuxPackages.nvidia_x11
     nccl
