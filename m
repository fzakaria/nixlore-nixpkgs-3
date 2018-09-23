From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkl: init at 2019.0.117
Date: Sun, 23 Sep 2018 18:03:24 +0000
Message-ID: <47182.rc219706552@nixpkgs.nixlore.dev>
In-Reply-To: <47182.rc219681022@nixpkgs.nixlore.dev>
References: <47182@nixpkgs.nixlore.dev> <47182.rc219681022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47182#discussion_r219706552
X-GitHub-Login: bhipple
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

Actually, are we sure `unfreeRedistributable` is working as intended?  I've started digging in, and it looks like Hydra doesn't actually build any of these things.  I spot-checked 5-10 packages and didn't see any of them on the [hydra nixpkgs jobset](https://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-jobs).  For example, consider the package [aliza](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/medicine/aliza/default.nix), which is nowhere to be found on Hydra despite having an `unfreeRedistributable` license.  Looking at the source code on hydra and the meta evaluator, it looks like there's no extra condition for free = false but redistributable.

There's another license, `unfreeRedistributableFirmware`, that *is* being built and distributed -- but the reason for that is that it declares itself as `free = true`.

At any rate, I think we can cleanup some of this logic and fix these issues by updating Hydra with an unfreePredicate filter that allows through redistributable packages.  There's an initial WIP RFC [here](https://github.com/NixOS/nixpkgs/pull/47237)
