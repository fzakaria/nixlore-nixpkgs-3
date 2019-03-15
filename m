From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add 'confinement' options to systemd.services
Date: Fri, 15 Mar 2019 00:40:23 +0000
Message-ID: <57519.rc265816474@nixpkgs.nixlore.dev>
In-Reply-To: <57519.patch.52299bccf5a5@nixpkgs.nixlore.dev>
References: <57519@nixpkgs.nixlore.dev> <57519.patch.52299bccf5a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57519#discussion_r265816474
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
> @@ -0,0 +1,192 @@
> [...]
> +          <emphasis role="strong">not</emphasis> included in the closure as
> +          well as paths from other options except those listed
> +          above.</para></note>
> +        '';
> +      };
> +
> +      options.confinement.binSh = lib.mkOption {
> +        type = types.nullOr types.path;

Also for this option I'm not sure if it's really good to provide it. Do you have any usecase that absolutely requires `dash` or so? I think it would be fine to just hardcode to always use `${pkgs.bash}/bin/sh` here
