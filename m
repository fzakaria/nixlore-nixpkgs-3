From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] any2nix-{api, website}: init
Date: Fri, 25 Dec 2026 20:33:04 +0000
Message-ID: <607358.rc5057009866@nixpkgs.nixlore.dev>
In-Reply-To: <607358.patch.ac7a1bd49da1@nixpkgs.nixlore.dev>
References: <607358@nixpkgs.nixlore.dev> <607358.patch.ac7a1bd49da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607358#discussion_r5057009866
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225203304.fUb0PyPdinp6AYEhdLN7r02RMBikMppvPKc2cbtu5fQ@z>

> diff --git a/nixos/modules/services/misc/any2nix-website.nix b/nixos/modules/services/misc/any2nix-website.nix
> @@ -0,0 +1,90 @@
> [...]
> +    };
> +
> +    extraEnvironment = lib.mkOption {
> +      type = lib.types.attrsOf lib.types.str;
> +      default = { };
> +      example = {
> +        RUST_LOG = "debug";
> +      };

this doesn't do anything unless you add `buildFeatures = [ "trace" ];`, right?
