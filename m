From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkl: init at 2019.0.117
Date: Sat, 22 Sep 2018 20:00:34 +0000
Message-ID: <47182.rc219681022@nixpkgs.nixlore.dev>
In-Reply-To: <47182.patch.0b82df8dbe85@nixpkgs.nixlore.dev>
References: <47182@nixpkgs.nixlore.dev> <47182.patch.0b82df8dbe85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47182#discussion_r219681022
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    longDescription = ''
> +      Intel Math Kernel Library (Intel MKL) optimizes code with minimal effort
> +      for future generations of Intel processors. It is compatible with your
> +      choice of compilers, languages, operating systems, and linking and
> +      threading models.
> +    '';
> +    homepage = https://software.intel.com/en-us/mkl;
> +    license = licenses.issl;

We should probably use `licenses.unfreeRedistributable` to build this on Hydra, or extend [isUnfree](https://github.com/NixOS/nixpkgs/blob/18.03/pkgs/stdenv/generic/check-meta.nix#L45) to support arbitrary unfree redistributable licenses.
