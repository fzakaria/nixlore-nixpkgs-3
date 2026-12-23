From: =?utf-8?b?Q2hyaXN0aWFuIEvDtmdsZXIgKGNocmlzLWFnZW50KQ==?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: enable openvino only on x86_64-linux
Date: Wed, 23 Dec 2026 09:42:23 +0000
Message-ID: <606330.patch.7bbe094676b3@nixpkgs.nixlore.dev>
In-Reply-To: <606330@nixpkgs.nixlore.dev>
References: <606330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606330/commits/7bbe094676b318bae38d1d17eb73e1a89625bad2
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/on/onnxruntime/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index e5bf08f22be1..cdc81921d4df 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -25,7 +25,10 @@
   cudaSupport ? config.cudaSupport,
   ncclSupport ? cudaSupport && cudaPackages.nccl.meta.available,
   tensorrtSupport ? cudaSupport && cudaPackages.tensorrt.meta.available,
-  openvinoSupport ? stdenv.hostPlatform.isLinux,
+  # Applications like Immich prefer OpenVINO over the CPU provider whenever it is
+  # available, which only costs memory on platforms without Intel hardware.
+  # https://github.com/NixOS/nixpkgs/issues/605843
+  openvinoSupport ? stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64,
   rocmSupport ? config.rocmSupport,
   coremlSupport ? stdenv.hostPlatform.isDarwin,
   withFullProtobuf ? false,
