From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor module improvements
Date: Tue, 17 Mar 2020 18:22:31 +0000
Message-ID: <82751.rc393882348@nixpkgs.nixlore.dev>
In-Reply-To: <82751.rc393805214@nixpkgs.nixlore.dev>
References: <82751@nixpkgs.nixlore.dev> <82751.rc393805214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82751#discussion_r393882348
X-GitHub-Login: roberth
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

> `res`

I mean the merge result. That didn't have to be the fold "accumulator".
