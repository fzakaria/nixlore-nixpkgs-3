From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generators default values
Date: Wed, 28 Mar 2018 21:22:12 +0000
Message-ID: <37874.rc177894359@nixpkgs.nixlore.dev>
In-Reply-To: <37874.patch.9bdf83197e23@nixpkgs.nixlore.dev>
References: <37874@nixpkgs.nixlore.dev> <37874.patch.9bdf83197e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37874#discussion_r177894359
X-GitHub-Login: aszlig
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

If `v` is already a string, why antiquote it?
