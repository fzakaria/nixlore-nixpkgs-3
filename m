From: "k32" <k32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: 3.6.1 -> 3.9.0
Date: Wed, 06 Feb 2019 15:32:33 +0000
Message-ID: <54115.rc254319564@nixpkgs.nixlore.dev>
In-Reply-To: <54115.rc254289781@nixpkgs.nixlore.dev>
References: <54115@nixpkgs.nixlore.dev> <54115.rc254289781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54115#discussion_r254319564
X-GitHub-Login: k32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
> @@ -23,19 +23,18 @@ let
> [...]
> -        rebar3-open = callPackage ../tools/build-managers/rebar3 {
> -          hermeticRebar3 = false;
> -        };
> -        rebar3 = callPackage ../tools/build-managers/rebar3 {
> -          hermeticRebar3 = true;
> -        };
> +        rebar3-open = callPackage ../tools/build-managers/rebar3 { };
> +        rebar3 = callPackage ../tools/build-managers/rebar3 { };

Hi,

In short, removal of the hermetic patch isn't against Nix's way of doing things: nix-build runs with network isolation (unless it's a fixed-output derivation) therefore rebar3 won't be able to download anything during the process of build.

Fetching dependencies is a different story. It was moved to a separate step. Using `rebar3 get-deps` produces fixed output (rebar3 itself uses sha256 to freeze the dependencies), so this is no worse than using `fetchurl`.

I described my reasoning more in depth here: https://github.com/NixOS/nixpkgs/issues/53834
