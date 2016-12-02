From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Fri, 02 Dec 2016 01:06:11 +0000
Message-ID: <15043.rc90570631@nixpkgs.nixlore.dev>
In-Reply-To: <15043.rc89673787@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev> <15043.rc89673787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#discussion_r90570631
X-GitHub-Login: Ericson2314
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

Added to commit message
