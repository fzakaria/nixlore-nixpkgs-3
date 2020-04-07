From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Tue, 07 Apr 2020 13:44:19 +0000
Message-ID: <84122.rc404819818@nixpkgs.nixlore.dev>
In-Reply-To: <84122.rc402734405@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev> <84122.rc402734405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r404819818
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -31,26 +30,28 @@ rec {
> [...]
> -    else if isFunction v then err "functions" v
> -    # let’s not talk about floats. There is no sensible `toString` for them.
> -    else if isFloat    v then err "floats" v
> -    else err "this value is" (toString v);
> +    let
> +      err = t: v: abort
> +        ("generators.mkValueStringDefault: " + "${t} not supported: ${toPretty { } v}"
> +        );

fixed in the new commit.
