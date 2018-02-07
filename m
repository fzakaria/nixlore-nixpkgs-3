From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonnet: Init at 2.3.0
Date: Wed, 07 Feb 2018 20:01:34 +0000
Message-ID: <34647.rc166738360@nixpkgs.nixlore.dev>
In-Reply-To: <34647.rc166359437@nixpkgs.nixlore.dev>
References: <34647@nixpkgs.nixlore.dev> <34647.rc166359437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34647#discussion_r166738360
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14941,6 +14941,72 @@ in {
> [...]
> +    patches = [ ../development/python-modules/pythonnet_remove_nuget_install_step.patch ];
> +
> +    preConfigure = ''
> +      [ -z "$dontPlacateNuget" ] && placate-nuget.sh
> +      [ -z "$dontPlacatePaket" ] && placate-paket.sh
> +    '';
> +
> +    UnmanagedExports127 = pkgs.fetchNuGet {

Done
