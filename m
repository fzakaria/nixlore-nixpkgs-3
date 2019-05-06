From: "isuruf" <isuruf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.loo-py: init at 2017.2
Date: Mon, 06 May 2019 23:29:17 +0000
Message-ID: <59657.rc281402903@nixpkgs.nixlore.dev>
In-Reply-To: <59657.patch.fe2d30e1c801@nixpkgs.nixlore.dev>
References: <59657@nixpkgs.nixlore.dev> <59657.patch.fe2d30e1c801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59657#discussion_r281402903
X-GitHub-Login: isuruf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/symengine/default.nix b/pkgs/development/libraries/symengine/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1p7hk163rgn1zzvjlq4vskblry3s2rg5bc7xlr08wfqckfr47bqc";
> +  };
> +
> +  buildInputs = [ cmake gmp flint ];
> +
> +  cmakeFlags = [
> +    "-DWITH_FLINT=ON"

In addition to this, use
```
    -DINTEGER_CLASS=flint
    -DWITH_SYMENGINE_THREAD_SAFE=yes
    -DWITH_MPC=yes
    -DWITH_LLVM=yes
    -DBUILD_FOR_DISTRIBUTION=yes
    -DBUILD_SHARED_LIBS=yes
```

and add dependencies on `mpfr, mpc, llvm`. (If you package symengine 0.4, you can use LLVM 3.8-8.0, if it's 0.3, LLVM 3.8-4.0. If LLVM is not in nix, you can skip it.) MPFR and MPC are kind of important dependencies (even though they are optional)
