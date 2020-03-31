From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Tue, 31 Mar 2020 19:53:15 +0000
Message-ID: <83888.rc401174454@nixpkgs.nixlore.dev>
In-Reply-To: <83888.patch.43873351ffed@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev> <83888.patch.43873351ffed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#discussion_r401174454
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/alternatives/blas/default.nix b/pkgs/build-support/alternatives/blas/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  version = "3";
> +  canonicalExtension = if stdenv.hostPlatform.isDarwin then ".dylib"
> +                       else ".so.${version}";
> +
> +
> +  is64bit = blasProvider.blas64 or false;
> +  blasImplementation = lib.nameFromURL blasProvider.name "-";

Why `nameFromURL blasProvider.name` instaed of `getName blasProvider`?
