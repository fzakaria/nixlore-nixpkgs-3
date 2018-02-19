From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] stdenv: inherit `src.meta` to allow moving most of `meta` into `src.meta`
Date: Mon, 19 Feb 2018 13:52:01 +0000
Message-ID: <35075.rc169080939@nixpkgs.nixlore.dev>
In-Reply-To: <35075.rc168965777@nixpkgs.nixlore.dev>
References: <35075@nixpkgs.nixlore.dev> <35075.rc168965777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35075#discussion_r169080939
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -36,7 +36,7 @@ let
>            package = args.package or (lib.attrByPath path (throw "Invalid package attribute path `${toString path}'") pkgs);
>          in "<listitem>"
>          + "<para><literal>pkgs.${name} (${package.meta.name})</literal>"
> -        + lib.optionalString (!package.meta.evaluates) " <emphasis>[UNAVAILABLE]</emphasis>"
> +        + lib.optionalString (!package.meta.available) " <emphasis>[UNAVAILABLE]</emphasis>"

I think `broken` has a more narrow meaning (this stopped working where it worked before), and the check also includes `platforms` and `license`?
