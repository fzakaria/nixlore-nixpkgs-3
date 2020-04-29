From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos.users-groups: Set up subuid/subgid mappings for all normal users
Date: Wed, 29 Apr 2020 10:25:11 +0000
Message-ID: <86278.rc417213121@nixpkgs.nixlore.dev>
In-Reply-To: <86278.rc417032397@nixpkgs.nixlore.dev>
References: <86278@nixpkgs.nixlore.dev> <86278.rc417032397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86278#discussion_r417213121
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -281,3 +281,32 @@ sub parseUser {
> [...]
> +
> +    foreach my $range (@{$u->{subGidRanges}}) {
> +        my $value = join(":", ($name, $range->{startGid}, $range->{count}));
> +        push @subGids, $value;
> +    }
> +
> +    if($u->{isNormalUser}) {
> +        my $offset = ($u->{uid} - 1000 + 1);

I've fixed this by not infering the subuid range from a UID but instead using the same approach as UID/GID allocation is using.
