From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: improve cli module
Date: Thu, 23 Jan 2020 18:27:57 +0000
Message-ID: <78337.rc370282788@nixpkgs.nixlore.dev>
In-Reply-To: <78337.rc370048661@nixpkgs.nixlore.dev>
References: <78337@nixpkgs.nixlore.dev> <78337.rc370048661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78337#discussion_r370282788
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -6,50 +6,77 @@ rec {
> [...]
> -  toGNUCommandLine =
> -    { renderKey ?
> -        key: if builtins.stringLength key == 1 then "-${key}" else "--${key}"
> +  toGNUCommandLine = {
> +    # how to string-format the option name;
> +    # by default one character is a short option (`-`),
> +    # more than one characters a long option (`--`).
> +    mkOptionName ?

yeah, it might not have been the best naming, but I’m arguing for consistency. We can’t change the `generators.nix` interface anymore, so we need to change this if we want consistency.
