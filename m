From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vllm: fix build due to missing dependency
Date: Sun, 27 Dec 2026 23:34:10 +0000
Message-ID: <608270.patch.fc741d234528@nixpkgs.nixlore.dev>
In-Reply-To: <608270@nixpkgs.nixlore.dev>
References: <608270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608270/commits/fc741d23452828398ffe61634d11c17e8f4b8637
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have previously been implicitly included from some
dependency, but now no dep seemingly has it, and vllm requires it, so
add it explicitly.
---
 pkgs/development/python-modules/vllm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 46df95a5de9d..923be70d603c 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -82,6 +82,7 @@
   ray,
   sentencepiece,
   setproctitle,
+  six,
   tiktoken,
   tokenizers,
   torch,
@@ -680,6 +681,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     ray
     sentencepiece
     setproctitle
+    six
     tiktoken
     tokenizers
     torch
