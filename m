From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: improve cli module
Date: Thu, 23 Jan 2020 20:46:24 +0000
Message-ID: <78337.rc370345529@nixpkgs.nixlore.dev>
In-Reply-To: <78337.rc370048661@nixpkgs.nixlore.dev>
References: <78337@nixpkgs.nixlore.dev> <78337.rc370048661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78337#discussion_r370345529
X-GitHub-Login: Gabriella439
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

It's not clear how consistency necessitates choosing a misleading name.  You could always add new utilities to `generators.nix` with a better naming convention later and deprecate the misleading naming convention without removing it.
