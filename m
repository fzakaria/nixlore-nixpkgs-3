From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Fri, 07 Jul 2017 20:45:27 +0000
Message-ID: <27105.rc126241510@nixpkgs.nixlore.dev>
In-Reply-To: <27105.rc125524980@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev> <27105.rc125524980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#discussion_r126241510
X-GitHub-Login: regellosigkeitsaxiom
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

As for prepending `extraHosts` before localhost, this will cause havoc, as explained in chosen answer of the article.
