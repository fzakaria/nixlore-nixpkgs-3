From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Tue, 04 Jul 2017 19:59:59 +0000
Message-ID: <27105.rc125524980@nixpkgs.nixlore.dev>
In-Reply-To: <27105.patch.635ecd802fd1@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev> <27105.patch.635ecd802fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#discussion_r125524980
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
>            ''
> -            127.0.0.1 localhost
> +            127.0.0.1 localhost ${foo}

According to the article, it might be desirable to have the variable before localhost to set the fqdn correctly.
Maybe the smarter solution is to prepend `extraHosts` before the localhost sections. Then there would be no need for an extra option.
