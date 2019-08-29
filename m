From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: add package option
Date: Thu, 29 Aug 2019 18:44:19 +0000
Message-ID: <67702.rc319218668@nixpkgs.nixlore.dev>
In-Reply-To: <67702.rc319211143@nixpkgs.nixlore.dev>
References: <67702@nixpkgs.nixlore.dev> <67702.rc319211143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67702#discussion_r319218668
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
> @@ -77,13 +77,21 @@ in {
> [...]
>          '';
>        };
> +
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.fwupd;
> +        description = ''
> +          Which fwupd package to use

The whole file uses multiline strings as descriptions, I don't think we should mix here.

Will add the missing period.
