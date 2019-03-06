From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Wed, 06 Mar 2019 14:04:44 +0000
Message-ID: <56922.rc262953872@nixpkgs.nixlore.dev>
In-Reply-To: <56922.patch.a978d3dcd2aa@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev> <56922.patch.a978d3dcd2aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#discussion_r262953872
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -0,0 +1,94 @@
> [...]
> +        description = ''
> +          List of additional command line paramters for knotd
> +        '';
> +      };
> +
> +      extraConfig = mkOption {
> +        type = types.lines;
> +        default = false;

The default value of `false` causes an error when enabling the services without any configuration:

```
error: The option value `services.knot.extraConfig' in `/home/andi/dev/nixos/nixpkgs-review/nixos/modules/services/networking/knot.nix' is not of type `strings concatenated with "\n"'.
```

It should probably be "" or `types.nullOr types.lines` with some additional logic to handle the empty config file (if that is even valid).
