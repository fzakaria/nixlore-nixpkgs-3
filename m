From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Wed, 24 Jul 2019 20:45:55 +0000
Message-ID: <65041.rc307013117@nixpkgs.nixlore.dev>
In-Reply-To: <65041.rc305609450@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.rc305609450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r307013117
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -72,6 +67,12 @@ in buildPythonPackage rec {
>    PYTORCH_BUILD_VERSION = version;
>    PYTORCH_BUILD_NUMBER = 0;
>  
> +  USE_FBGEMM = 0; # this can't build because of CMAKE downloads
> +  USE_MKLDNN = 0; # mkl with cuda is broken
> +  USE_NCCL = 0; # multigpu looks broken broken

~Maybe this is because nvlink is attempting to perform checks in the GPU runtime?~

Update: I found the symbols in `"${nccl.dev}"/lib/libnccl_static.a` but they seem to fail lookups on build, even when they are included in $NIX_LDFLAGS. Manually setting `NCCL_*` environment variables seems to fix this!
