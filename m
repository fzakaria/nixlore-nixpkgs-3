From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fixup! caffe: add Darwin support
Date: Tue, 07 Aug 2018 14:41:01 +0000
Message-ID: <44616.patch.3c592b0cbd5f@nixpkgs.nixlore.dev>
In-Reply-To: <44616@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616/commits/3c592b0cbd5fa0b89b3208db87b0d6b1912907dc
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/caffe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/caffe/default.nix b/pkgs/applications/science/math/caffe/default.nix
index 9b681da3f16c..c8764deeccfb 100644
--- a/pkgs/applications/science/math/caffe/default.nix
+++ b/pkgs/applications/science/math/caffe/default.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
                 ++ lib.optional ncclSupport nccl
                 ++ lib.optionals leveldbSupport [ leveldb snappy ]
                 ++ lib.optionals pythonSupport [ python numpy ]
-                ++ lib.optionals stdenv.isDarwin [ macblas Accelerate ] #CoreGraphics CoreVideo ]
+                ++ lib.optionals stdenv.isDarwin [ macblas Accelerate CoreGraphics CoreVideo ]
                 ++ lib.optionals (!stdenv.isDarwin) [ openblas ]
                 ;
 
