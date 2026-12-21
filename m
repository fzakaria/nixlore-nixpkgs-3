From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.compressed-tensors: skip failing test on aarch64-linux
Date: Mon, 21 Dec 2026 22:28:43 +0000
Message-ID: <605745.patch.c3f617ef6181@nixpkgs.nixlore.dev>
In-Reply-To: <605745@nixpkgs.nixlore.dev>
References: <605745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605745/commits/c3f617ef6181626f3c46217a5889f43c9174348b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221222843.0T8HadRtKx3fNwHRbHfYK2qr3sX37bUli89JuFdEXt4@z>

---
 pkgs/development/python-modules/compressed-tensors/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/compressed-tensors/default.nix b/pkgs/development/python-modules/compressed-tensors/default.nix
index a70fa24bf73a..68f247b4f02b 100644
--- a/pkgs/development/python-modules/compressed-tensors/default.nix
+++ b/pkgs/development/python-modules/compressed-tensors/default.nix
@@ -131,6 +131,7 @@ buildPythonPackage (finalAttrs: {
     # RuntimeError: Failed to initialize cpuinfo!
     "test_mxfp4_scales_e2e"
     "test_mxfp8_scales_e2e"
+    "test_round_to_wider_dtype_does_not_overflow"
   ]
   ++ lib.optionals (isLinux && isAarch64 && cudaSupport) [
     # assert torch.all(quantized_model_output == quantized_model(inp))
