From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos.users-groups: Set up subuid/subgid mappings for all normal users
Date: Tue, 19 May 2020 17:18:47 +0000
Message-ID: <86278.rc427468613@nixpkgs.nixlore.dev>
In-Reply-To: <86278.patch.5733967290f1@nixpkgs.nixlore.dev>
References: <86278@nixpkgs.nixlore.dev> <86278.patch.5733967290f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86278#discussion_r427468613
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

Are system users never going to need subuid mapping? Maybe it's best if there is a new `subuidMap` attribute on the user that defaults to `isNormalUser`?
