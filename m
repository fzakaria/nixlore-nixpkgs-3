From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix the automatic override for networking.nameservers when services.bind is enabled.
Date: Sun, 17 Sep 2017 18:30:07 +0000
Message-ID: <29503.rc139317611@nixpkgs.nixlore.dev>
In-Reply-To: <29503.patch.8cb717cf62cd@nixpkgs.nixlore.dev>
References: <29503@nixpkgs.nixlore.dev> <29503.patch.8cb717cf62cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29503#discussion_r139317611
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -151,6 +151,15 @@ in
>          ";
>        };
>  
> +      resolveLocalQueries = mkOption {
> +        type = types.bool;
> +        default = true;
> +        description = ''
> +          Whether dnsmasq should resolve local queries (i.e. add 127.0.0.1 to

s/dnsmasq/bind/, right?
