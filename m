From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Mon, 31 Oct 2016 16:52:51 +0000
Message-ID: <18380.rc85782156@nixpkgs.nixlore.dev>
In-Reply-To: <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev> <18380.patch.10bc213de092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#discussion_r85782156
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -17,10 +17,25 @@ rec {
> [...]
>    isOptionType = isType "option-type";
>    mkOptionType =
> -    { # Human-readable representation of the type.
> +    { # Human-readable representation of the type, should be equivalent to
> +      # the type function name.
>        name
> +    , # Description of the type.
> +      description ? null

nit: The comment should distinguish the two, by mentioning that the description is defined recursively, by embedding the type of the wrapped type, if any.
