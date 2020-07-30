From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.grub: add theme option
Date: Thu, 30 Jul 2020 19:21:24 +0000
Message-ID: <83678.rc463218169@nixpkgs.nixlore.dev>
In-Reply-To: <83678.rc449826735@nixpkgs.nixlore.dev>
References: <83678@nixpkgs.nixlore.dev> <83678.rc449826735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83678#discussion_r463218169
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -359,6 +362,28 @@ sub GrubFs {
> [...]
> +        $conf .= "
> +            # Sets theme.
> +            set theme=" . ($grubBoot->path eq "/" ? "" : $grubBoot->path) . "/theme/theme.txt
> +            export theme
> +            # Load theme fonts
> +         ";
> +
> +         find( { wanted => sub { # TODO: recursive glob for *.pf2 in theme, rewrite path from $theme/(.*) to $1

> The wanted function takes no arguments but rather does its work through a collection of variables.
> 
>     `$File::Find::dir` is the current directory name,
>     `$_` is the current filename within that directory
>     `$File::Find::name` is the complete pathname to the file.
> 

https://perldoc.perl.org/File/Find.html#The-wanted-function

I believe you should be able to replace `$_` with `$File::Find::name` to fix the issue with files in subfolders.
