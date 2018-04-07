From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_pytorch:_0.2.0_=E2=86=92_0.3.1_with_CUDA_and_cu?= =?utf-8?q?DNN?=
Date: Sat, 07 Apr 2018 19:41:01 +0000
Message-ID: <38530.rc179926089@nixpkgs.nixlore.dev>
In-Reply-To: <38530.rc179924919@nixpkgs.nixlore.dev>
References: <38530@nixpkgs.nixlore.dev> <38530.rc179924919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38530#discussion_r179926089
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8469,7 +8469,17 @@ in {
> [...]
> +  };
> +
> +  pytorchWithCuda = self.pytorch.override {
> +    cudaSupport = true;
> +  };
> +
> +  pytorchWithoutCuda = self.pytorch.override {
> +    cudaSupport = false;

@andersk looks like I messed with history. I actually tried my old version and stumbled upon issue mentioned here. https://github.com/NixOS/nixpkgs/pull/32438#issuecomment-378405683

Still, yours commit 7a851ad4c fails for me with the message:
```
nix-shell -p python36Packages.pytorch --show-trace                                                                                  
error: while evaluating the attribute ‘buildInputs’ of the derivation ‘shell’ at /opt/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating the attribute ‘patches’ of the derivation ‘python3.6-pytorch-0.3.1’ at /opt/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating anonymous function at /opt/nixpkgs/pkgs/build-support/fetchpatch/default.nix:8:1, called from /opt/nixpkgs/pkgs/development/python-modules/pytorch/default.nix:41:6:
anonymous function at /opt/nixpkgs/pkgs/build-support/fetchurl/default.nix:38:1 called with unexpected argument ‘extraPrefix’, at /opt/nixpkgs/pkgs/build-support/fetchpatch/default.nix:10:1
```
