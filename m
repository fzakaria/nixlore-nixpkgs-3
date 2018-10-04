From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkl: init at 2019.0.117
Date: Thu, 04 Oct 2018 02:25:14 +0000
Message-ID: <47182.rc222521464@nixpkgs.nixlore.dev>
In-Reply-To: <47182.patch.0b82df8dbe85@nixpkgs.nixlore.dev>
References: <47182@nixpkgs.nixlore.dev> <47182.patch.0b82df8dbe85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47182#discussion_r222521464
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  dontPatchELF = true;
> +
> +  # Since these are unmodified binaries from Intel, they do not depend on stdenv
> +  # and we can make them fixed-output derivations for cache efficiency.
> +  outputHashAlgo = "sha256";
> +  outputHashMode = "recursive";
> +  outputHash = if stdenvNoCC.isDarwin
> +    then "0000000000000000000000000000000000000000000000000000"

@smaret can you try building this again and let me know what the fixed-output hash is for Mac?
