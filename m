From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak-cs: add to nixpkgs
Date: Thu, 17 Nov 2016 13:09:09 +0000
Message-ID: <20129.rc88447814@nixpkgs.nixlore.dev>
In-Reply-To: <20129.patch.bfc1ba475ab4@nixpkgs.nixlore.dev>
References: <20129@nixpkgs.nixlore.dev> <20129.patch.bfc1ba475ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20129#discussion_r88447814
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/riak-cs.nix b/nixos/modules/services/databases/riak-cs.nix
> @@ -0,0 +1,200 @@
> [...]
> +        example = literalExample "pkgs.riak";
> +        description = ''
> +          Riak package to use.
> +        '';
> +      };
> +
> +      nodeName = mkOption {
> +        type = types.string;

For this and all following `types.string` usages, it is recommended to use `types.str` instead. ([reason](https://github.com/NixOS/nixpkgs/blob/master/lib/types.nix#L141-L143))
