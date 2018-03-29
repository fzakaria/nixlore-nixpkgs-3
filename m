From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generators default values
Date: Thu, 29 Mar 2018 14:37:26 +0000
Message-ID: <37874.rc178076733@nixpkgs.nixlore.dev>
In-Reply-To: <37874.rc177894359@nixpkgs.nixlore.dev>
References: <37874@nixpkgs.nixlore.dev> <37874.rc177894359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37874#discussion_r178076733
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -20,6 +26,32 @@ in
> [...]
> +   */
> +  mkValueStringDefault = {}: v: with builtins;
> +    let err = t: v: abort
> +          ("generators.mkValueStringDefault: " +
> +           "${t} not supported: ${toPretty {} v}");
> +    in   if isInt      v then toString v
> +    # we default to not quoting strings
> +    else if isString   v then ''${v}''

This was a leftover, because I first thought quoting the string might be a good idea.
