From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/32] python3Packages.tensorrt: match the wheel name on CUDA 13.5 and newer
Date: Mon, 28 Dec 2026 03:58:24 +0000
Message-ID: <608339.patch.4c7c16887d09@nixpkgs.nixlore.dev>
In-Reply-To: <608339@nixpkgs.nixlore.dev>
References: <608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608339/commits/4c7c16887d09fb388009b6a4318d2d2fb1586eaa
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228035824.drIPwqfIrg0LnOLcQYuv44EhSfA-mXd4BvT4UK4YgVM@z>

Assisted-by: Freehand (OpenAI gpt-6.3-astra)
---
 pkgs/development/python-modules/tensorrt/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensorrt/default.nix b/pkgs/development/python-modules/tensorrt/default.nix
index 9c955d55843e..ed3c127a8656 100644
--- a/pkgs/development/python-modules/tensorrt/default.nix
+++ b/pkgs/development/python-modules/tensorrt/default.nix
@@ -20,8 +20,9 @@ in
 buildPythonPackage {
   # Make sure to add the cudaNamePrefix tag since we're not using cudaPackages.buildRedist but this is a
   # redistributable.
-  pname = "${cudaPackages.cudaNamePrefix}-${pname}";
-
+  name = "${cudaPackages.cudaNamePrefix}-${pname}-${version}";
+  pname =
+    if cudaPackages.cudaAtLeast "13.5" then pname else "${cudaPackages.cudaNamePrefix}-${pname}";
   inherit version;
 
   # cudaPackages.tensorrt.src contains wheels for python 3.14 from TensorRT 11.1.
