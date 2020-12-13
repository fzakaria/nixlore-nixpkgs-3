From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Sun, 13 Dec 2020 22:28:15 +0000
Message-ID: <56985.rc542020158@nixpkgs.nixlore.dev>
In-Reply-To: <56985.rc263146447@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.rc263146447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r542020158
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -101,4 +101,201 @@ rec {
> [...]
> +    if tree == null
> +      then true
> +      else
> +        if path == []
> +          then false
> +          else
> +            let
> +              component = builtins.head path;

That doesn't work, as `with lib;` is only enabled on a per-function level and `isPrefixOfLeafPath` doesn't have it, so it seems that it's needed.

I could add a `with lib;` to it, but is there a drawback/benefit of using `lib` vs `builtins`? It appeared to me that it's nice to only use builtins when possible, so that it's clear that you could easily copy out the function if needed / that it has not dependencies.
