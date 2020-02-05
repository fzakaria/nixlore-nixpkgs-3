From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Wed, 05 Feb 2020 21:23:47 +0000
Message-ID: <78482.rc375515392@nixpkgs.nixlore.dev>
In-Reply-To: <78482.rc375206646@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev> <78482.rc375206646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#discussion_r375515392
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/llvm.nix b/pkgs/development/compilers/llvm/10/llvm.nix
> @@ -0,0 +1,191 @@
> [...]
> +  '' + ''
> +    patchShebangs test/BugPoint/compile-custom.ll.py
> +
> +    # Fix test so that no extra locale files are needed
> +    # substituteInPlace test/tools/llvm-ar/mri-utf8.test \
> +    #  --replace en_US.UTF-8 C.UTF-8
> +
> +    # Fix x86 gold test on non-x86 platforms

The patch can be removed too, as this is also fixed upstream.
