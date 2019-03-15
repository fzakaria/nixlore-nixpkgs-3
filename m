From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add 'confinement' options to systemd.services
Date: Fri, 15 Mar 2019 00:37:01 +0000
Message-ID: <57519.rc265815991@nixpkgs.nixlore.dev>
In-Reply-To: <57519.patch.52299bccf5a5@nixpkgs.nixlore.dev>
References: <57519@nixpkgs.nixlore.dev> <57519.patch.52299bccf5a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57519#discussion_r265815991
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

What's this option useful for? If people want to turn off certain isolation options, they can set `PrivateDevices = false`, etc. themselves. This option would only introduce one additional layer of abstraction, of which NixOS has enough already imo
