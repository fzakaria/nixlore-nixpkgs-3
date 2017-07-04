From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Tue, 04 Jul 2017 19:52:09 +0000
Message-ID: <27105.rc125524444@nixpkgs.nixlore.dev>
In-Reply-To: <27105.rc125394296@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev> <27105.rc125394296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#discussion_r125524444
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -187,11 +199,11 @@ in
>          "rpc".source = pkgs.glibc.out + "/etc/rpc";
>  
>          # /etc/hosts: Hostname-to-IP mappings.
> -        "hosts".text =
> +        "hosts".text = let foo = concatStringsSep " " cfg.extraLocalHosts; in

What my predecessor meant to say, is that `foo` is in general not a good name for a variable as it is too generic.
