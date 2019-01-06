From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: fix modules-directory for extraPackages
Date: Sun, 06 Jan 2019 22:01:04 +0000
Message-ID: <53051.rc245524368@nixpkgs.nixlore.dev>
In-Reply-To: <53051.rc245503949@nixpkgs.nixlore.dev>
References: <53051@nixpkgs.nixlore.dev> <53051.rc245503949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53051#discussion_r245524368
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/soapysdr/default.nix b/pkgs/applications/misc/soapysdr/default.nix
> @@ -18,24 +22,21 @@ in stdenv.mkDerivation {
> [...]
>  
>    postFixup = lib.optionalString (lib.length extraPackages != 0) ''
> -    # Join all plugins via symlinking
> -    for i in ${toString extraPackages}; do
> -      ${lndir}/bin/lndir -silent $i $out
> +    mkdir -p $out/${modulesPath}
> +    for package in ${toString extraPackages}; do
> +      ${lndir}/bin/lndir -silent $package/${modulesPath} $out/${modulesPath}

what i find weird:
- without wrapping `SoapySDRServer` running it wont find my limesdr.
- when i export `SOAPY_SDR_ROOT` first it can find it, even without it being wrapped.
which kind of contradicts `SOAPY_SDR_ROOT` being set at compile-time. but it obviously gets set at compile-time, either defaulting to `CMAKE_INSTALL_PREFIX` or by being set explicitly with `cmakeFlags` (which i tried, but doesn't make any difference).

so yeah... even tho i would prefer a `cleaner`(tm) solution we should stick to full symlinking as it as been before.
i will clean up this PR tomorrow.
