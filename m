From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: enable zstd support
Date: Wed, 30 Dec 2026 19:33:57 +0000
Message-ID: <543183.rc5102239042@nixpkgs.nixlore.dev>
In-Reply-To: <543183.rc4779672506@nixpkgs.nixlore.dev>
References: <543183@nixpkgs.nixlore.dev> <543183.rc4779672506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543183#discussion_r5102239042
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230193357.xanF9JY2DWSmgzxecMIrNvYpvb2UP6tBJw8iBVnUOOU@z>

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -522,6 +524,10 @@ stdenv.mkDerivation (
>          # multiple targets.
>          (lib.cmakeFeature "LLVM_BINUTILS_INCDIR" "${libbfd.plugin-api-header}/include")
>        ]
> +      ++ optionals (zstd != null) [
> +        (lib.cmakeFeature "LLVM_ENABLE_ZSTD" "FORCE_ON")

sorry for being absent for so long. I've updated the change, does it match what you were thinking of?
