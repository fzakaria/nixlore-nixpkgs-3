From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: init
Date: Fri, 01 Mar 2019 18:57:53 +0000
Message-ID: <55936.rc261719618@nixpkgs.nixlore.dev>
In-Reply-To: <55936.patch.085751b63b4a@nixpkgs.nixlore.dev>
References: <55936@nixpkgs.nixlore.dev> <55936.patch.085751b63b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55936#discussion_r261719618
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
> @@ -0,0 +1,217 @@
> [...]
> +        default = false;
> +        description = ''
> +          Whether to enable snapserver.
> +        '';
> +      };
> +
> +      port = mkOption {
> +        type = types.ints.u16;

Forgot about this: Can use `types.port` here, same for the other port options :)
