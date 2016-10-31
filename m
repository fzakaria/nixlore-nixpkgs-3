From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Mon, 31 Oct 2016 17:21:11 +0000
Message-ID: <18380.rc85787908@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r85787908
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -245,23 +287,46 @@ rec {
> [...]
> +           if (t1.name != t1'.name) || (t2.name != t2'.name)
> +             then null
> +           # Both wrapped types are unmergeable
> +           else if ((mt1 == null) && (mt2 == null))
> +             then null
> +           else functor.type
> +                  (if mt1 != null then mt1 else t1)
> +                  (if mt2 != null then mt2 else t2);

This is not a commutative behaviour, either both types should be mergeable, or we should not be able to merge this either type.
