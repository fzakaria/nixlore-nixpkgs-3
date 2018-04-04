From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rootston: Use an attribute set and the new keyboard configuration format
Date: Wed, 04 Apr 2018 06:32:52 +0000
Message-ID: <38401.rc179038328@nixpkgs.nixlore.dev>
In-Reply-To: <38401.patch.1c8fb853f2c9@nixpkgs.nixlore.dev>
References: <38401@nixpkgs.nixlore.dev> <38401.patch.1c8fb853f2c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38401#discussion_r179038328
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rootston.nix b/nixos/modules/programs/rootston.nix
> @@ -53,32 +49,50 @@ in {
> [...]
>        description = ''
>          Default configuration for rootston (used when called without any
>          parameters).
>        '';
>      };
>  
> +    extraConfig = mkOption {
> +      type = types.attrs;

`toINI` only accepts `attrsets of attrsets of any`, anything else will make it crash iirc. So this should really be `attrsOf (attrsOf undefined)`.
