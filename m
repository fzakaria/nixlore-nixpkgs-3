From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor module improvements
Date: Tue, 17 Mar 2020 16:23:10 +0000
Message-ID: <82751.rc393805214@nixpkgs.nixlore.dev>
In-Reply-To: <82751.patch.e931de58a2f7@nixpkgs.nixlore.dev>
References: <82751@nixpkgs.nixlore.dev> <82751.patch.e931de58a2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82751#discussion_r393805214
X-GitHub-Login: danbst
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

why?
