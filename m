From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Wed, 15 Apr 2020 19:13:29 +0000
Message-ID: <83888.rc409074077@nixpkgs.nixlore.dev>
In-Reply-To: <83888.patch.43873351ffed@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.patch.43873351ffed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r409074077
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/alternatives/blas/default.nix b/pkgs/build-support/alternatives/blas/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  version = "3";
> +  canonicalExtension = if stdenv.hostPlatform.isLinux
> +                       then "${stdenv.hostPlatform.extensions.sharedLibrary}.${version}"
> +                       else stdenv.hostPlatform.extensions.sharedLibrary;
> +
> +
> +  is64bit = blasProvider.blas64 or false;
> +  blasImplementation = lib.getName blasProvider.name;

`lib.getName` works on derivations, not strings. That way it can use `pname` if available.
