From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.{bintools{,-unwrapped,NoLibc},tblgen}: Fix metadata
Date: Mon, 21 Dec 2026 17:53:09 +0000
Message-ID: <605112.rc5005563846@nixpkgs.nixlore.dev>
In-Reply-To: <605112.patch.2a5e5151f016@nixpkgs.nixlore.dev>
References: <605112@nixpkgs.nixlore.dev> <605112.patch.2a5e5151f016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605112#discussion_r5005563846
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bintools.nix b/pkgs/development/compilers/llvm/common/bintools.nix
> @@ -25,9 +26,7 @@ runCommand "${pname}-${version}"
>        inherit llvm lld;
>      };
>      __structuredAttrs = true;
> -    meta = {
> -      inherit (llvm.meta) teams;
> -    };
> +    meta = llvm_meta;

```suggestion
    meta = llvm_meta // {
      description = "LLVM binary utilities for manipulating object files and archives";
      homepage = "https://llvm.org/docs/CommandGuide/";
    };
```
or something to this effect, perhaps?
