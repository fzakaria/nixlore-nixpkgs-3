From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sun, 24 Feb 2019 05:11:19 +0000
Message-ID: <56227.rc259603859@nixpkgs.nixlore.dev>
In-Reply-To: <56227.r207135683@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev> <56227.r207135683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#discussion_r259603859
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -46,8 +46,10 @@ rec {
>      internal ? null,
>      # Whether the option shows up in the manual.
>      visible ? null,
> -    # Whether the option can be set only once
> +    # Whether the option can be set only once.
>      readOnly ? null,
> +    # Anything extra.
> +    extra ? null

This is an unnecessarily hacky way to get the functionality you're implementing with it. If you need additional module settings when options have a certain value, use a proper module for that instead of abusing mkOption's arguments.

Do to this you'll need to do a data transformation for `config.nix`, changing all the `foo = mkUse { ... }` into a list of modules that each define the option and do the extra things.

Or just write it as a normal module, with additional config being applied in the config section.
