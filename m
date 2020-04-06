From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: make all plugins optional
Date: Mon, 06 Apr 2020 07:15:06 +0000
Message-ID: <84433.rc403874352@nixpkgs.nixlore.dev>
In-Reply-To: <84433.rc403860297@nixpkgs.nixlore.dev>
References: <84433@nixpkgs.nixlore.dev> <84433.rc403860297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84433#discussion_r403874352
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -195,7 +183,12 @@ in {
>          description = ''
>            Extra packages that provide NetworkManager plugins.
>          '';
> -        apply = list: basePackages ++ list;
> +        apply = list: with pkgs; [
> +          crda

Can I add a conditional on kernel being >= 4.15? (or how to do it)
