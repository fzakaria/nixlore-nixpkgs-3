From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 03:11:34 +0000
Message-ID: <84122.rc405233350@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405233350
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -317,58 +326,58 @@ rec {
> [...]
>      let
>        # Add in the default value for this option, if any.
>        defs' =
> -          (optional (opt ? default)
> -            { file = head opt.declarations; value = mkOptionDefault opt.default; }) ++ defs;
> +        (optional (opt ? default)
> +        { file = head opt.declarations; value = mkOptionDefault opt.default; }
> +        ) ++ defs;

the attribute set should be indented to distinct between the function name and function arguments. the last `)` is already fixed in the latest `nixpkgs-fmt` commit.
