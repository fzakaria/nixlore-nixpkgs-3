From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: disable transparent huge pages (TLP) before starting Redis
Date: Sun, 01 Sep 2019 06:59:54 +0000
Message-ID: <67768.rc319746001@nixpkgs.nixlore.dev>
In-Reply-To: <67768.rc319741156@nixpkgs.nixlore.dev>
References: <67768@nixpkgs.nixlore.dev> <67768.rc319741156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67768#discussion_r319746001
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -224,6 +229,16 @@ in
>  
>      environment.systemPackages = [ cfg.package ];
>  
> +    systemd.services.disable-transparent-huge-pages = {
> +      enable = config.services.redis.enable;

I want to keep it anyway, because this job will move out of the Redis module eventually.
