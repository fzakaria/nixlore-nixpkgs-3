From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: move systemd-provided NSS modules to systemd module
Date: Tue, 05 May 2020 18:01:32 +0000
Message-ID: <86940.rc420303123@nixpkgs.nixlore.dev>
In-Reply-To: <86940.rc420120920@nixpkgs.nixlore.dev>
References: <86940@nixpkgs.nixlore.dev> <86940.rc420120920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86940#discussion_r420303123
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -138,6 +138,9 @@ in
>  
>      users.users.resolved.group = "systemd-resolve";
>  
> +    # add to nss hosts database if enabled and nscd enabled
> +    system.nssDatabases.hosts = optional config.services.nscd.enable "resolve [!UNAVAIL=return]";

I don't think these comments are really helpful. The first line just states the obvious. Why is the second one good here @dasJ?
