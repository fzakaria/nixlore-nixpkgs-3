From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: move systemd-provided NSS modules to systemd module
Date: Tue, 05 May 2020 13:45:37 +0000
Message-ID: <86940.rc420120920@nixpkgs.nixlore.dev>
In-Reply-To: <86940.patch.7426bec45ef0@nixpkgs.nixlore.dev>
References: <86940@nixpkgs.nixlore.dev> <86940.patch.7426bec45ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86940#discussion_r420120920
X-GitHub-Login: dasJ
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

Maybe also add a comment that `system.nssModules` is set in `nixos/modules/system/boot/systemd.nix`?
