From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: add package option
Date: Thu, 29 Aug 2019 18:45:42 +0000
Message-ID: <67702.rc319219245@nixpkgs.nixlore.dev>
In-Reply-To: <67702.rc319211849@nixpkgs.nixlore.dev>
References: <67702@nixpkgs.nixlore.dev> <67702.rc319211849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67702#discussion_r319219245
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
> @@ -102,18 +110,18 @@ in {
> [...]
>      systemd.tmpfiles.rules = [
>        "d /var/lib/fwupd 0755 root root -"
>      ];
>    };
>  
>    meta = {
> -    maintainers = pkgs.fwupd.meta.maintainers;
> +    maintainers = cfg.package.meta.maintainers;

Agred
