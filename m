From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Fri, 03 Apr 2020 07:23:57 +0000
Message-ID: <84122.rc402784236@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r402784236
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -156,10 +156,12 @@ rec {
> [...]
> -          in if ss != {} then optionAttrSetToDocList' opt.loc ss else [];
> +          let
> +            ss = opt.type.getSubOptions opt.loc;
> +          in if ss != { } then optionAttrSetToDocList' opt.loc ss else [ ];
>        in
> -        [ docOption ] ++ subOptions) (collect isOption options);
> +        [ docOption ] ++ subOptions
> +    ) (collect isOption options);

This shouldn't be expanded.
