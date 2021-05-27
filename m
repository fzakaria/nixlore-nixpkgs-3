From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Thu, 27 May 2021 15:07:03 +0000
Message-ID: <86967.rc640715343@nixpkgs.nixlore.dev>
In-Reply-To: <86967.patch.b07602a604d6@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev> <86967.patch.b07602a604d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#discussion_r640715343
X-GitHub-Login: dotlambda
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

Is there a reason for these not to start with a `/`?
```suggestion
  nonEmptyPathWithoutTrailingSlash = addCheckDesc "non-empty without trailing slash" types.path
    (s: isNonEmpty s && (builtins.match ".+/" s) == null);
```
Note that this doesn't make much sense:
* any `path` is non-empty
* the path `/` has a trailing slash but is still allowed (even before this change)
