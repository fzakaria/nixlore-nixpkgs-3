From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: Add 'confinement' options to systemd.services
Date: Fri, 15 Mar 2019 01:03:49 +0000
Message-ID: <57519.rc265819941@nixpkgs.nixlore.dev>
In-Reply-To: <57519.rc265815991@nixpkgs.nixlore.dev>
References: <57519@nixpkgs.nixlore.dev> <57519.rc265815991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57519#discussion_r265819941
X-GitHub-Login: aszlig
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

This option is actually very useful, particularly the `chroot-only` mode, which allows the application to take care of further restricting itself on its own. Not needing to have `/dev`, `/proc` and `/sys` lowers the attack surface by a huge factor, but of course the application needs to have sandboxing built-in (LibreOffice Online does that for example).
