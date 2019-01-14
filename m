From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm_{6,7}: enable BPF target, fix bcc
Date: Mon, 14 Jan 2019 03:15:09 +0000
Message-ID: <53920.rc247378581@nixpkgs.nixlore.dev>
In-Reply-To: <53920.patch.5e2ac7e5fd24@nixpkgs.nixlore.dev>
References: <53920@nixpkgs.nixlore.dev> <53920.patch.5e2ac7e5fd24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53920#discussion_r247378581
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/6/llvm.nix b/pkgs/development/compilers/llvm/6/llvm.nix
> @@ -13,9 +13,11 @@
> [...]
>  , enableManpages ? false
> -# Mesa requires AMDGPU target
> -, enableTargets ? [ stdenv.hostPlatform stdenv.targetPlatform "AMDGPU" ]
>  , enableSharedLibraries ? true
> +# Mesa requires AMDGPU target
> +# BPF is used by bcc
> +, enableTargets ? [ stdenv.hostPlatform stdenv.targetPlatform "AMDGPU" "BPF" ]
> +, enablePFM ? !stdenv.isDarwin

Is this used? Looks like a copy-pasta.
