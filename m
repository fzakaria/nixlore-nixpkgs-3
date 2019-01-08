From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Tue, 08 Jan 2019 03:29:57 +0000
Message-ID: <53416.rc245868497@nixpkgs.nixlore.dev>
In-Reply-To: <53416.r190079649@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.r190079649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r245868497
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale/funkwhale.nix
> @@ -0,0 +1,329 @@
> [...]
> +        default = "yourdomain";
> +        description = ''
> +          The definitive, public domain you will use for your instance
> +        '';
> +      };
> +
> +      protocol = mkOption {
> +        type = types.str;

`types.enum [ "http" "https" ]`
