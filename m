From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix CUDA build
Date: Sun, 27 Dec 2026 23:29:44 +0000
Message-ID: <608174.c8133213890@nixpkgs.nixlore.dev>
In-Reply-To: <608174@nixpkgs.nixlore.dev>
References: <608174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608174#issuecomment-8133213890
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227232944.LFCcL5H0z6CN53EJovtlp33W6ZnhwGU-0Bj-j8dDUgc@z>

In addition to needing `nvtx`, I am getting:

> /nix/store/9vvp8fjajfjvsr57v3d3prhcpj53242y-stdenv-linux/setup: line 263: remove-references-to: command not found

Seems to need

```diff
diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index e5bf08f22be1..707ee97bcc14 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -16,6 +16,7 @@
   nlohmann_json,
   pkg-config,
   python3Packages,
+  removeReferencesTo,
   re2,
   zlib,
   protobuf,
@@ -208,6 +209,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   )
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_nvcc
+    removeReferencesTo
   ]
   ++ lib.optionals isCudaJetson [
     cudaPackages.autoAddCudaCompatRunpath
```
