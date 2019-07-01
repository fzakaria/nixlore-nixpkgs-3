From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS config option to disable networking entirely
Date: Mon, 01 Jul 2019 20:42:17 +0000
Message-ID: <63541.rc299209460@nixpkgs.nixlore.dev>
In-Reply-To: <63541.rc299198739@nixpkgs.nixlore.dev>
References: <63541@nixpkgs.nixlore.dev> <63541.rc299198739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63541#discussion_r299209460
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
> @@ -59,10 +59,9 @@ in
>            '';
>  
>          restartTriggers = [
> -          config.environment.etc.hosts.source
>            config.environment.etc."nsswitch.conf".source
>            config.environment.etc."nscd.conf".source
> -        ];
> +        ] ++ optional config.networking.enable config.environment.etc.hosts.source;

Fair question, I should probably have called that out. It's because if networking is disabled, `/etc/hosts` doesn't get created at all, and `config.environment.etc.hosts` is undefined. But nscd is still usable without network so it shouldn't get automatically disabled entirely.

Thanks for reviewing!
