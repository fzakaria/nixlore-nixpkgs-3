From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: disable transparent huge pages (TLP) before starting Redis
Date: Sun, 01 Sep 2019 02:07:35 +0000
Message-ID: <67768.rc319741181@nixpkgs.nixlore.dev>
In-Reply-To: <67768.patch.afd448a9fad7@nixpkgs.nixlore.dev>
References: <67768@nixpkgs.nixlore.dev> <67768.patch.afd448a9fad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67768#discussion_r319741181
X-GitHub-Login: flokli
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
> +      description = "Disable Transparent Huge Pages (required by Redis)";
> +      after = [ "sysinit.target" "local-fs.target" ];

as long as we don't set `DefaultDependencies=no`, it already depends on `sysinit.target`, and `local-fs.target` became part of `sysinit.target` in https://github.com/NixOS/nixpkgs/pull/61321, so this line can be dropped.
