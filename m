From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos.users-groups: Set up subuid/subgid mappings for all normal users
Date: Wed, 20 May 2020 21:38:18 +0000
Message-ID: <86278.rc428322363@nixpkgs.nixlore.dev>
In-Reply-To: <86278.rc427468613@nixpkgs.nixlore.dev>
References: <86278@nixpkgs.nixlore.dev> <86278.rc427468613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86278#discussion_r428322363
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -281,3 +281,58 @@ sub parseUser {
> [...]
> +    }
> +
> +    foreach my $range (@{$u->{subGidRanges}}) {
> +        my $value = join(":", ($name, $range->{startGid}, $range->{count}));
> +        push @subGids, $value;
> +    }
> +
> +    if($u->{isNormalUser}) {

I missed that you could set the `subUidRanges` explicitly
