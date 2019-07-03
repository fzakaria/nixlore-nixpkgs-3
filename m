From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/deluge: add user/group/openFirewall opts and extraction packages to path
Date: Wed, 03 Jul 2019 05:10:26 +0000
Message-ID: <64112.rc299778605@nixpkgs.nixlore.dev>
In-Reply-To: <64112.rc299479935@nixpkgs.nixlore.dev>
References: <64112@nixpkgs.nixlore.dev> <64112.rc299479935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64112#discussion_r299778605
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -118,36 +118,78 @@ in {
> [...]
> +          '';
> +        };
>        };
>  
>        deluge.web = {
>          enable = mkEnableOption "Deluge Web daemon";
> +
> +        user = mkOption {

Locally I’ve changed `cfg.group` and seen the change reflected in the unit file, Deluge still works and the downloaded files from it also have that group. I’ve not tested `cfg.user`.
