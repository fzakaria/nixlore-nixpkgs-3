From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Thu, 27 May 2021 15:25:34 +0000
Message-ID: <86967.rc640732337@nixpkgs.nixlore.dev>
In-Reply-To: <86967.rc640715343@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev> <86967.rc640715343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#discussion_r640732337
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -24,13 +24,15 @@ let
>  
>    specialFSTypes = [ "proc" "sysfs" "tmpfs" "ramfs" "devtmpfs" "devpts" ];
>  
> +  nonEmptyWithoutTrailingSlash = addCheckDesc "non-empty without trailing slash" types.str
> +    (s: isNonEmpty s && (builtins.match ".+/" s) == null);

I just copied the check used by #95406
