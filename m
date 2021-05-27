From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Thu, 27 May 2021 15:11:41 +0000
Message-ID: <86967.rc640719681@nixpkgs.nixlore.dev>
In-Reply-To: <86967.patch.b07602a604d6@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev> <86967.patch.b07602a604d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#discussion_r640719681
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -55,6 +57,19 @@ let
> [...]
>  
> +      depends = mkOption {
> +        default = [ ];
> +        example = [ "/persist" ];
> +        type = types.listOf nonEmptyWithoutTrailingSlash;
> +        description = ''
> +          List of paths that should be mounted before this one. Note that you do
> +          not need to add the value of .device or .mountPoint to this list.

Do you mean
```suggestion
          List of paths that should be mounted before this one. Note that you do
          not need to add the exact value of .device or .mountPoint to this list.
```
?
I would just leave out the second sentence but mention that it is not checked whether there is another filesystem which actually mounts that path.
