From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-users-groups.pl: create intermediate home directories as 0755
Date: Fri, 09 Aug 2019 21:28:06 +0000
Message-ID: <50857.rc312653555@nixpkgs.nixlore.dev>
In-Reply-To: <50857.patch.b1d575de6b08@nixpkgs.nixlore.dev>
References: <50857@nixpkgs.nixlore.dev> <50857.patch.b1d575de6b08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50857#discussion_r312653555
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -213,7 +219,11 @@ sub parseUser {
>  
>      # Create a home directory.
>      if ($u->{createHome}) {
> -        make_path($u->{home}, { mode => 0700 }) if ! -e $u->{home};
> +        if (! -e $u->{home}) {
> +             my @dirs = splitdir($u->{home});
> +             make_path(catdir(@dirs[0..$#dirs - 1]), { mode => 0755 });

Wouldn't it be simpler to only call `make_path` on the last component? That functions seems to create all intermediate directories already
