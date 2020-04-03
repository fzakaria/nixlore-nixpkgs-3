From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Fri, 03 Apr 2020 04:32:02 +0000
Message-ID: <84122.rc402731136@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r402731136
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/debug.nix b/lib/debug.nix
> @@ -95,17 +94,20 @@ rec {
> [...]
> +        if (n == 0) then fn v
> +        else if isList v then map (modify (n - 1) fn) v
> +        else if isAttrs v then mapAttrs
> +          (const (modify (n - 1) fn)) v
> +        else v;
>      in trace (generators.toPretty { allowPrettyValues = true; }
> -               (modify depth snip x)) y;
> +      (modify depth snip x)) y;

How to handle this? the indentation doesn't match. Should there be a newline after `in`?
