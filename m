From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] python3Packages.vllm: fix compatibility with transformers 5.27
Date: Fri, 25 Dec 2026 17:39:18 +0000
Message-ID: <607317.patch.c3da6db29f9c@nixpkgs.nixlore.dev>
In-Reply-To: <607317@nixpkgs.nixlore.dev>
References: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317/commits/c3da6db29f9ca1420d02b06d88e63af854efa680
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173918.twHkKgL-ZiR3KF6cLYWTThFuRaqtJr0BmupVtB7sEn0@z>

Pin vLLM and its transitive dependencies to transformers_5_25, as required by vLLM 0.35.

Assisted-by: OpenCode (mistral-5-flash)
---
 .../development/python-modules/vllm/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 46df95a5de9d..c631406be790 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -82,12 +82,14 @@
   ray,
   sentencepiece,
   setproctitle,
+  six,
   tiktoken,
-  tokenizers,
+  tokenizers_0,
   torch,
   torchaudio,
   torchvision,
-  transformers,
+  # vLLM 0.35 requires transformers>=5.16.1,<5.26
+  transformers_5_25,
   uvicorn,
   xgrammar,
   # linux-only
@@ -640,7 +642,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     blake3
     cachetools
     cbor2
-    compressed-tensors
+    (compressed-tensors.override { transformers = transformers_5_25; })
     depyf
     einops
     fastapi
@@ -665,7 +667,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     opentelemetry-exporter-otlp
     opentelemetry-sdk
     opentelemetry-semantic-conventions-ai
-    outlines
+    (outlines.override { transformers = transformers_5_25; })
     pandas
     partial-json-parser
     prometheus-fastapi-instrumentator
@@ -680,16 +682,17 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     ray
     sentencepiece
     setproctitle
+    six
     tiktoken
-    tokenizers
+    tokenizers_0
     torch
     # vLLM needs Torch's compiler to be present in order to use torch.compile
     torch.stdenv.cc
     torchaudio
     torchvision
-    transformers
+    transformers_5_25
     uvicorn
-    xgrammar
+    (xgrammar.override { transformers = transformers_5_25; })
   ]
   ++ uvicorn.optional-dependencies.standard
   ++ aioprometheus.optional-dependencies.starlette
