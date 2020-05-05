From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: move systemd-provided NSS modules to systemd module
Date: Tue, 05 May 2020 20:06:23 +0000
Message-ID: <86940.rc420374190@nixpkgs.nixlore.dev>
In-Reply-To: <86940.patch.7426bec45ef0@nixpkgs.nixlore.dev>
References: <86940@nixpkgs.nixlore.dev> <86940.patch.7426bec45ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86940#discussion_r420374190
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -138,6 +138,10 @@ in
>  
>      users.users.resolved.group = "systemd-resolve";
>  
> +    # add resolve to nss hosts database if enabled and nscd enabled
> +    # system.nssModules is configured in nixos/modules/system/boot/systemd.nix

This isn't enough. We need to mkOrder in such a way that we're sure `dns` follows `resolve`
