From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Sat, 26 Nov 2016 16:17:37 +0000
Message-ID: <15043.rc89673787@nixpkgs.nixlore.dev>
In-Reply-To: <15043.patch.39753f536013@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev> <15043.patch.39753f536013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#discussion_r89673787
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -1,14 +1,14 @@
> [...]
> +  vanillaStdenv = (import ../. {
> +    inherit lib allPackages system platform;
>      crossSystem = null;
>      # Ignore custom stdenvs when cross compiling for compatability
>      config = builtins.removeAttrs config [ "replaceStdenv" ];
> -  };
> -  vanillaStdenv = (import ../. (args // argClobber // {
> -    allPackages = args: allPackages (argClobber // args);

Note:
This is fine, because, as the stdenv are now explicitly forced to provide a `config` attribute, by the fact that this commit removes the `config` value from `top-level/default.nix`. This `config` attribute would necessary be the `config` attribute given as argument to the `vanillaStdenv`.  So there is no need to make a custom version of `allPackages` here.
