From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor module improvements
Date: Tue, 17 Mar 2020 17:30:16 +0000
Message-ID: <82751.rc393850066@nixpkgs.nixlore.dev>
In-Reply-To: <82751.rc393805214@nixpkgs.nixlore.dev>
References: <82751@nixpkgs.nixlore.dev> <82751.rc393805214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82751#discussion_r393850066
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -410,7 +415,7 @@ rec {
>      # Type-check the remaining definitions, and merge them. Or throw if no definitions.
>      mergedValue =
>        if isDefined then
> -        foldl' (res: def:
> +        foldl (res: def:

Because `foldl'` is the strict version, it would evaluate `res` (which is `type.merge loc defsFinal`) *before* checking all the types, so a merging of the types would be attempted even before they are all checked to be of the correct type, which would lead to an error `Conflicting definitions` rather than `is not of type`. See the test I added for this, which would not succeed without this change.
