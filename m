From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos.users-groups: Set up subuid/subgid mappings for all normal users
Date: Tue, 19 May 2020 19:33:22 +0000
Message-ID: <86278.rc427550194@nixpkgs.nixlore.dev>
In-Reply-To: <86278.rc427468613@nixpkgs.nixlore.dev>
References: <86278@nixpkgs.nixlore.dev> <86278.rc427468613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86278#discussion_r427550194
X-GitHub-Login: adisbladis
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

If they need it they can still set it up declaratively using the NixOS users module. This PR is about automatic allocation, which I think only makes sense for a normal user.
