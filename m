From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: improve cli module
Date: Thu, 23 Jan 2020 10:48:39 +0000
Message-ID: <78337.rc370048661@nixpkgs.nixlore.dev>
In-Reply-To: <78337.patch.7228a3c0bcd8@nixpkgs.nixlore.dev>
References: <78337@nixpkgs.nixlore.dev> <78337.patch.7228a3c0bcd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78337#discussion_r370048661
X-GitHub-Login: roberth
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

Good idea to avoid the last use of `render` here, but `mk` seems a bit odd. The `mk` prefix is normally used for functions that assemble attrsets or derivations. These functions deconstruct rather than construct, so I'd go with `from`.
