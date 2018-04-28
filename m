From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] module system: better option pretty-printing (add quotes when necessary)
Date: Sat, 28 Apr 2018 21:22:08 +0000
Message-ID: <20839.rc184865288@nixpkgs.nixlore.dev>
In-Reply-To: <20839.rc184860966@nixpkgs.nixlore.dev>
References: <20839@nixpkgs.nixlore.dev> <20839.rc184860966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20839#discussion_r184865288
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -127,7 +127,17 @@ rec {
> [...]
> -  showOption = concatStringsSep ".";
> +  showOption =
> +  let
> +    # adds qoutes when string isn't valid nix identifier
> +    # https://github.com/NixOS/nix/blob/a5e761dddb6b090b233aebe29dc30ebfbc058dab/src/libexpr/lexer.l#L87
> +    quotesWhenNeeded = x:
> +      if x == "<name>" || x == "<name?>" || x == "*"  # special cases needed for documentation
> +          || builtins.match ''[a-zA-Z\_][a-zA-Z0-9\_\'\-]*'' x != null

This regex should be treated inverted - matched shouldn't be enclosed in double quotes
