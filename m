From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Fri, 03 Apr 2020 04:25:47 +0000
Message-ID: <84122.rc402729729@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r402729729
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -42,42 +42,39 @@ rec {
> [...]
> +      # are forbidden (lists, attrsets, functions). `null` values are omitted.
> +      mkOption ? k: v:
> +        if v == null
> +        then [ ]
> +        else [ (mkOptionName k) (lib.generators.mkValueStringDefault { } v) ]
>      }:
> -    options:
> +      options:

This shouldn't be indented. However, also considering not having a newline on `{`.
