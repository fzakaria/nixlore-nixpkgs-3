From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove networking.hostConf option
Date: Mon, 25 Nov 2019 00:29:24 +0000
Message-ID: <74032.rc349959903@nixpkgs.nixlore.dev>
In-Reply-To: <74032.patch.918c2ca01aab@nixpkgs.nixlore.dev>
References: <74032@nixpkgs.nixlore.dev> <74032.patch.918c2ca01aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74032#discussion_r349959903
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -185,8 +172,7 @@ in
>            ${cfg.extraHosts}
>          '';
>  
> -        # /etc/host.conf: resolver configuration file
> -        "host.conf".text = cfg.hostConf;
> +        "host.conf".text = mkDefault "multi on\n";

We should add a reference to https://github.com/nixos/nixpkgs/issues/19148 here.
