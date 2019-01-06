From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: fix modules-directory for extraPackages
Date: Sun, 06 Jan 2019 14:29:16 +0000
Message-ID: <53051.rc245510656@nixpkgs.nixlore.dev>
In-Reply-To: <53051.rc245503949@nixpkgs.nixlore.dev>
References: <53051@nixpkgs.nixlore.dev> <53051.rc245503949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53051#discussion_r245510656
X-GitHub-Login: markuskowa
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

There is always a little bit of a chicken-egg problem with the plugins, since they require the soapy library. With the modules we have at the moment, the whole wrapping is only needed for the `SoapySDRServer` from `soapyremote`. The binaries that come with `limesuite` are unnecessarily wrapped. All packages that will use soapy as backend and build against `soapysdr-with-plugins` do not need to worry, since `SOAPY_SDR_ROOT` is set at compile time and we have symlinked all modules into the base of `soapysdr-with-plugins`.
Suggestions: we take the version that you have now (symlinking only the lib modules) but also create a wrapper for the `SoapySDRServer` binary explicitly (in $out/bin).

The alternative could be to add an attribute `wrappedBinaries` to all plugins where it is excplicitly stated, which binaries should be symlinked and wrapped. However, since it is really only needed for one binary at moment, this seems to be a little bit of an overkill.
