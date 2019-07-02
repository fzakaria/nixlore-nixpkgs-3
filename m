From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/deluge: add user/group/openFirewall opts and extraction packages to path
Date: Tue, 02 Jul 2019 14:37:55 +0000
Message-ID: <64112.rc299517251@nixpkgs.nixlore.dev>
In-Reply-To: <64112.rc299479935@nixpkgs.nixlore.dev>
References: <64112@nixpkgs.nixlore.dev> <64112.rc299479935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64112#discussion_r299517251
X-GitHub-Login: infinisil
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

And even so, the web user can default to the daemon user, so you can change both to the same value with the single option `services.deluge.user`, which should be enough.
