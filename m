From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos filesystems: unify special filesystems handling
Date: Sat, 17 Sep 2016 09:58:55 +0000
Message-ID: <17822.rc79280813@nixpkgs.nixlore.dev>
In-Reply-To: <17822.rc79280736@nixpkgs.nixlore.dev>
References: <17822@nixpkgs.nixlore.dev> <17822.rc79280736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17822#discussion_r79280813
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -97,11 +99,22 @@ let
> [...]
>  
> +      early = mkOption {
> +        default = false;
> +        type = types.bool;
> +        internal = true;
> +        description = ''
> +	  Mount this filesystem very early during boot. At the moment of
> +	  mounting no disks are exposed, so this option is primarily for

This option was later removed and replaced by `boot.specialFileSystems` set.
