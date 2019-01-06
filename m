From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapysdr: fix modules-directory for extraPackages
Date: Sun, 06 Jan 2019 10:49:10 +0000
Message-ID: <53051.rc245503949@nixpkgs.nixlore.dev>
In-Reply-To: <53051.patch.bb5c86d4040c@nixpkgs.nixlore.dev>
References: <53051@nixpkgs.nixlore.dev> <53051.patch.bb5c86d4040c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53051#discussion_r245503949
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

Now the binaries are not linked anymore. As a consequence binaries from the modules, such as `SoapySDRServer`, are not wrapped any longer.
