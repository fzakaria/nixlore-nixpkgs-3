From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Wed, 05 Feb 2020 11:38:10 +0000
Message-ID: <78482.rc375205918@nixpkgs.nixlore.dev>
In-Reply-To: <78482.patch.f111c6f9ceba@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev> <78482.patch.f111c6f9ceba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#discussion_r375205918
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/llvm.nix b/pkgs/development/compilers/llvm/10/llvm.nix
> @@ -0,0 +1,191 @@
> [...]
> +    rm test/tools/dsymutil/X86/op-convert.test
> +  '' + optionalString (stdenv.hostPlatform.system == "armv6l-linux") ''
> +    # Seems to require certain floating point hardware (NEON?)
> +    rm test/ExecutionEngine/frem.ll
> +  '' + ''
> +    patchShebangs test/BugPoint/compile-custom.ll.py
> +
> +    # Fix test so that no extra locale files are needed

IIRC, this substitution won't apply any more. Remove 3 lines?
