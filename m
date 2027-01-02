From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchaudio: skip OOMing tests in gpuCheck
Date: Sat, 02 Jan 2027 08:25:54 +0000
Message-ID: <610486.patch.c4dd07650bf4@nixpkgs.nixlore.dev>
In-Reply-To: <610486@nixpkgs.nixlore.dev>
References: <610486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610486/commits/c4dd07650bf4ca30886affa5b93bec38086d1b80
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/torchaudio/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index f79b1b4f23d8..b38907c4ed09 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -175,10 +175,19 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
       TORCHAUDIO_TEST_ALLOW_SKIP_IF_NO_CUDA = 0;
     };
 
-    disabledTests = old.disabledTests or [ ] ++ [
+    disabledTests = (old.disabledTests or [ ]) ++ [
       # RuntimeError: probability tensor contains either `inf`, `nan` or element < 0
       "TestWaveRNN and test_torchscript_infer"
     ];
+
+    disabledTestPaths = (old.disabledTestPaths or [ ]) ++ [
+      # OOMs (VRAM) on a RTX 4000 Ada (20GB total VRAM)
+      # torch.OutOfMemoryError: CUDA out of memory.
+      # Tried to allocate 556.00 MiB. GPU 0 has a total capacity of 19.60 GiB of which 461.12 MiB is free.
+      "test/torchaudio_unittest/functional/autograd_cuda_test.py::TestAutogradLfilterCUDA::test_apply_beamforming"
+      "test/torchaudio_unittest/functional/functional_cuda_test.py::TestLFilterFloat64::test_pitch_shift_shape_2"
+      "test/torchaudio_unittest/functional/functional_cuda_test.py::TestLFilterFloat64::test_pitch_shift_shape__4"
+    ];
   });
 
   meta = {
