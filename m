From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add 'confinement' options to systemd.services
Date: Fri, 15 Mar 2019 01:55:58 +0000
Message-ID: <57519.rc265827010@nixpkgs.nixlore.dev>
In-Reply-To: <57519.rc265815991@nixpkgs.nixlore.dev>
References: <57519@nixpkgs.nixlore.dev> <57519.rc265815991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57519#discussion_r265827010
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
> @@ -0,0 +1,192 @@
> [...]
> +            <refentrytitle>system</refentrytitle>
> +            <manvolnum>3</manvolnum>
> +          </citerefentry> library function to execute commands.
> +        '';
> +      };
> +
> +      options.confinement.mode = lib.mkOption {
> +        type = types.enum [ "full-apivfs" "chroot-only" ];

Yeah, but this all is still possible if we remove this option and have a `full-apivfs` setup by default (setting all the `serviceConfig` sandboxy values to `true` with a `mkDefault`), and then let the service writers turn off every protection they don't want manually.
